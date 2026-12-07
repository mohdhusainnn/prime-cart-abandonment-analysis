# Amazon Prime Cart Abandonment Analysis

A case-study project that finds where shoppers leave the purchase funnel, who abandons most, and how much revenue is at risk. Built with Excel and SQL.

![Dashboard](images/dashboard.png)

## Key results
- 985 sessions analysed (October 2025) after cleaning
- Overall conversion rate: 33.71%
- Cart abandonment rate: 50.30%
- Revenue at risk: $22,743.88 (average abandoned cart $71.07)
- Biggest funnel leak: Cart to Checkout (only 73.35% continue)
- Non-Prime shoppers abandon 61.45% of carts vs 43.22% for Prime members
- Direct and Organic Search hold about 56% of the revenue at risk

## What I did
1. **Cleaned the data:** removed 15 duplicate sessions, standardised text, fixed 20 mixed-format dates, labelled blank categories as "Unknown", and flagged outliers instead of deleting them.
2. **Analysed in Excel:** PivotTables, KPI sheet, and a dashboard with 3 charts.
3. **Reconciled in SQL:** wrote 5 queries and matched them to the Excel numbers. The PRD query for revenue at risk kept one unrealistic cart (80 items for $28.77), so I added Value_Flag and Value_Missing filters to make SQL match Excel.
4. **Recommended 3 actions:** show full price and delivery date on the cart page, offer a Prime trial to Non-Prime shoppers at checkout, and send reminders for high-value carts from Direct traffic.

## Limitations
One month of data, small samples for some groups (for example Tablet Non-Prime has only 18 carts), and the data shows patterns, not causes. The suggested actions should be tested with A/B tests.

## Files
- `excel/` the analysis workbook
- `sql/` the five SQL queries
- `reports/` one-page summary and dashboard (PDF)

## Tools
Excel (PivotTables, formulas, charts), SQL (SQLite).
