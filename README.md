# Marketing Campaign Performance Dashboard

## Project Overview

An end-to-end marketing analytics project focused on evaluating advertising campaign performance across Facebook Ads and Google Ads.

The project covers the complete data analytics workflow, from SQL data extraction, integration and cleaning to interactive dashboard development in Tableau Public.

**[View Interactive Tableau Dashboard](https://public.tableau.com/app/profile/alla.samoilenko/viz/MarketingCampaignPerformanceDashboard_17959764119210/MarketingCampaignPerformanceDashboard)**

## Dashboard Preview

![Marketing Campaign Performance Dashboard](Marketing Campaign Performance Dashboard.png)

## Tools & Technologies

- SQL (PostgreSQL)
- DBeaver
- Tableau Public
- CSV
- GitHub

## Business Objectives

- Monitor key marketing performance indicators.
- Compare Facebook Ads and Google Ads performance.
- Evaluate campaign efficiency and conversion rates.
- Analyze the relationship between advertising spend and lead generation.
- Identify opportunities for marketing budget optimization.

## Data Preparation

Integrated data from four relational database tables:

- `facebook_ads_basic_daily`
- `facebook_campaign`
- `facebook_adset`
- `google_ads_basic_daily`

SQL techniques used:

- CTEs (Common Table Expressions)
- LEFT JOIN
- UNION ALL
- CASE WHEN
- COALESCE
- Regular expressions
- URL decoding and UTM parameter extraction
- Data aggregation and transformation

The final analytical dataset was exported to CSV and imported into Tableau Public.

[View SQL Script](marketing_analysis.sql)

## Marketing KPIs

| Metric | Description |
|---|---|
| Spend | Total advertising expenditure |
| Impressions | Total ad impressions |
| Clicks | Total ad clicks |
| Leads | Total generated leads |
| CTR | Click-through rate |
| CPC | Cost per click |
| CPM | Cost per 1,000 impressions |
| CPL | Cost per lead |
| ROMI | Return on marketing investment |
| Clicks to Leads | Click-to-lead conversion rate |
| Reach to Leads | Reach-to-lead conversion rate |

## Dashboard Features

- Nine KPI cards
- Dual-axis chart for spend and leads analysis
- Monthly performance trends
- Campaign ranking by selected metric
- Campaign efficiency scatter plot
- Dynamic metric selection
- FIXED LOD calculations
- Correlation analysis
- Interactive dashboard filter actions
- Filters by date, platform, campaign, ad set and UTM campaign

## Key Findings

| KPI | Overall Result |
|---|---:|
| Total Spend | 28.62M |
| Impressions | 70.81M |
| Clicks | 636.86K |
| Leads | 12.26K |
| CTR | 0.90% |
| CPC | 44.94 |
| CPL | 2,335.35 |
| CPM | 404.22 |
| ROMI | 122% |
| Spend-to-Leads Correlation | 0.786 |

- Advertising spend and lead generation show a strong positive correlation (r = 0.786). However, correlation does not imply causation.
- Campaign acquisition costs vary substantially, indicating potential opportunities for budget optimization.
- The interactive dashboard enables users to compare campaign performance across advertising platforms and identify trends over time.

## Skills Demonstrated

- SQL querying
- Data extraction and integration
- Data cleaning and transformation
- Marketing analytics
- KPI reporting
- Descriptive statistics
- Correlation analysis
- Data visualization
- Interactive dashboard development
- Business performance analysis

## Project Context

Educational portfolio project completed as part of the GoIT Data Analytics Professional Training Program.

## Author

**Alla Samoilenko — Junior Data Analyst**

- [LinkedIn](https://www.linkedin.com/in/alla-samoilenko)
- [GitHub](https://github.com/mssamoilenko)
- [Tableau Dashboard](https://public.tableau.com/app/profile/alla.samoilenko/viz/MarketingCampaignPerformanceDashboard_17959764119210/MarketingCampaignPerformanceDashboard)
