# Decoding Customer Value

## Project Overview
This project analyzes the purchasing behavior of 3,900 retail customers to identify high-value segments and recommend ways to retain them. The data was cleaned in Python, segmented in SQL, and visualized in Power BI.

![Customer value dashboard](customer%20value%20db.png)

## Objectives
- Clean and prepare customer transaction data.
- Segment customers by value.
- Compare spending, promotion use, and satisfaction across segments.
- Build an interactive Power BI dashboard.
- Recommend retention actions for each segment.

## Tools & Technologies
- Python (Pandas, Matplotlib, Seaborn)
- SQL (PostgreSQL)
- Power BI
- Microsoft Excel

## How Customers Were Scored
Customer Value Score = 60% purchase amount + 40% number of previous purchases. Customers were then split into three similar-sized tiers.

| Tier | Customers | Average purchase | Share of purchase value | Used a promotion |
|---|---|---|---|---|
| High | 1,287 | $85.52 | 47% | 42% |
| Medium | 1,305 | $60.01 | 34% | 44% |
| Low | 1,308 | $34.19 | 19% | 43% |

## Key Insights
- The top tier is 33% of customers but 47% of total purchase value.
- 43% of customers used a promotion, and the rate is almost the same in every tier.
- Every subscriber used a promotion, compared with 22% of non-subscribers.
- Satisfaction is similar across tiers, at 61% to 64%.
- Clothing and Accessories bring in 77% of purchase value.

## Recommendations
1. Retain high-value customers with loyalty benefits.
2. Upsell and cross-sell to medium-value customers.
3. Re-engage low-value customers with targeted campaigns.
4. Test a gradual cut in discounts on a small group before rolling it out.

## Limitations
- The top tier spends more partly because purchase amount is 60% of the score.
- The data is a single snapshot without purchase dates, so it cannot measure retention over time or prove cause and effect.

## Project Files
- `raw dataset.csv`: original data
- `data_cleaning.ipynb`: data cleaning and customer scoring
- `cleaned dataset for sql.csv`: cleaned data
- `visualization.ipynb`: charts and exploratory analysis
- `segmentation_queries.sql`: SQL queries, ready to run
- `Segmentation Queries.docx`: SQL queries and results
- `Customer Value Project Dashboard Power BI.pbix`: dashboard
- `Executive Summary.docx`: findings and recommendations
- `Playbook.docx`: retention playbook

## Author
**Sristi Carolene Toppo**
