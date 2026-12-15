CREATE OR REPLACE FUNCTION pg_temp.decode_url_part(p varchar)
RETURNS varchar AS
$$
SELECT convert_from(
    CAST(
        E'\\x' ||
        string_agg(
            CASE
                WHEN length(r.m[1]) = 1
                THEN encode(convert_to(r.m[1], 'SQL_ASCII'), 'hex')
                ELSE substring(r.m[1] FROM 2 FOR 2)
            END,
            ''
        ) AS bytea
    ),
    'UTF8'
)
FROM regexp_matches(
    replace($1, '+', ' '),
    '%[0-9a-f][0-9a-f]|.',
    'gi'
) AS r(m);
$$ LANGUAGE SQL IMMUTABLE STRICT;

WITH ads_data AS (
    SELECT
        fads.ad_date,
        fcamp.campaign_name,
        adset.adset_name,
        fads.spend,
        fads.impressions,
        fads.reach,
        fads.clicks,
        fads.leads,
        fads.value,
        fads.url_parameters,
        fads.total,
        'Facebook' AS source
    FROM public.facebook_ads_basic_daily AS fads
    LEFT JOIN public.facebook_campaign AS fcamp
        ON fads.campaign_id = fcamp.campaign_id
    LEFT JOIN public.facebook_adset AS adset
        ON fads.adset_id = adset.adset_id

    UNION ALL

    SELECT
        googleads.ad_date,
        googleads.campaign_name,
        googleads.adset_name,
        googleads.spend,
        googleads.impressions,
        googleads.reach,
        googleads.clicks,
        googleads.leads,
        googleads.value,
        googleads.url_parameters,
        NULL AS total,
        'Google' AS source
    FROM public.google_ads_basic_daily AS googleads
),

utm_data AS (
    SELECT
        *,
        SUBSTRING(
            url_parameters
            FROM '(?:^|[?&])utm_campaign=([^&]*)'
        ) AS utm_raw
    FROM ads_data
)

SELECT
    ad_date,
    source,
    campaign_name,
    adset_name,
    CASE
        WHEN utm_raw IS NULL THEN NULL
        WHEN LOWER(utm_raw) = 'nan' THEN NULL
        WHEN utm_raw = '' THEN NULL
        ELSE LOWER(pg_temp.decode_url_part(utm_raw))
    END AS utm_campaign,
    SUM(COALESCE(spend, 0)) AS total_spend,
    SUM(COALESCE(clicks, 0)) AS total_clicks,
    SUM(COALESCE(impressions, 0)) AS total_impressions,
    SUM(COALESCE(reach, 0)) AS total_reach,
    SUM(COALESCE(leads, 0)) AS total_leads,
    SUM(COALESCE(value, 0)) AS total_value
FROM utm_data
GROUP BY
    ad_date,
    source,
    campaign_name,
    adset_name,
    utm_campaign
ORDER BY
    ad_date,
    source,
    campaign_name,
    adset_name;