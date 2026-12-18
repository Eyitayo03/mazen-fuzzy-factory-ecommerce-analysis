# Maven Fuzzy Factory — E-Commerce Sales, Traffic & Refund Analysis

End-to-end analysis of **472,871 website sessions** and **32,313 unique orders** (March 2012 – March 2015) using **SQL Server (SSMS)** and **Power BI**.

![Maven Fuzzy Factory Power BI Dashboard](<img width="3075" height="1763" alt="maven_fuzzy_factory PDF_page-0001 (1)" src="https://github.com/user-attachments/assets/f677b4ae-cfb4-4a2c-951e-6d086092e9c6" />)


## Video Walkthrough & Dashboard Download
- [Download the Power BI file (.pbix)](https://drive.google.com/file/d/1A4gg4JWyRGo73n3O_MUVQxuMpdvyBsc0/view?usp=sharing)
- [Watch the dashboard demonstration](https://drive.google.com/file/d/1mpEDZDQrR01MFrEd29458M_FW5trGA8A/view?usp=drive_link)

## Headline KPIs
| Metric | Value |
| :--- | :--- |
| Website Sessions | 472,871 |
| Unique Orders | 32,313 |
| Session-to-Order Conversion Rate | 6.83% |
| Total Revenue | $1,938,509.82 |
| Average Order Value (AOV) | $59.99 |
| Total Refunds | 1,731 ($85,338.69) |

## Tools & Workflow
- **SQL Server (T-SQL):** Enforced primary keys across 6 relational tables (`website_sessions`, `website_pageviews`, `orders_mav`, `order_items`, `order_item_refunds`, `products`), standardized 83,328 blank/`NULL` `utm_source` rows to `Direct / Organic`, and ran 10 business queries.
- **Power BI & DAX:** Built a star/snowflake schema with a dedicated `Calendar` table, fixed currency types, created KPI measures, and designed an interactive dashboard with **Year**, **Marketing Channel**, and **Device Type** slicers.

## Key Insights & Recommendations
1. **Flagship product concentration:** *The Original Mr. Fuzzy* drives $1,211,057.78 (62.47% of product revenue), while cross-sell items add 7,712 units ($299,044.88). Bundle flagship orders with *The Hudson River Mini Bear* ($150,489.82) at checkout to lift AOV.
2. **Paid search reliance:** `gsearch` generates 316,035 sessions (66.83%), `Direct / Organic` brings 83,328 (17.62%), `bsearch` brings 62,823 (13.29%), and `socialbook` brings 10,685 (2.26%). Grow SEO and email retention to lower paid-search dependency.
3. **Q4 holiday peaks:** Monthly revenue peaks in December 2014 ($144,823.02). Scale stock and ad spend ahead of November–December and run targeted Q1/Q2 promos.
4. **Mobile opportunity:** Desktop accounts for 327,027 sessions (69.16%) versus 145,844 (30.84%) on mobile. Streamline mobile checkout to lift conversion.
5. **Product refunds:** Refunds total 1,731 items ($85,338.69, or 4.40% of gross revenue). Audit quality and product listings on *The Birthday Sugar Panda* relative to *The Forever Love Bear*.

## Repository Files
- `maven_fuzzy_factory_analysis.sql` — Primary keys, cleaning updates, and 10 business queries
- `Maven_Fuzzy_Factory_Dashboard.pbix` — Interactive Power BI report
- `Maven_Fuzzy_Factory_Dashboard.png` — Full dashboard preview image
- `Maven_Fuzzy_Factory_Report.pdf` — Written analytical report
