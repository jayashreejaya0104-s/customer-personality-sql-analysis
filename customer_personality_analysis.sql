-- =========================================================================
-- CUSTOMER PERSONALITY SQL ANALYSIS
-- =========================================================================

USE marketing_project;

-- =========================================================================
-- QUERY 1: Customer Profile & Spending Power by Education
-- =========================================================================
--
-- KEY FINDINGS:
-- 1. Biggest Market Volume (Graduation): Customers with a Graduation degree
--    make up half of the entire customer base (1,116 out of 2,216 valid rows)
--    and still spend strongly (621.69 on average).
-- 2. Highest Individual Value (PhD): PhD customers earn the highest average
--    income (56,145.31) and spend the most per person (676.73), making them
--    the top premium segment.
-- 3. Clear Income-to-Spend Pattern: Across all groups, higher average income
--    directly matches higher average spending.
-- 4. Low-Spend Segment (Basic): Customers with Basic education earn far less
--    (20,306.26) and spend nearly 8x less (81.80) than Graduation/PhD groups.
--
-- BUSINESS TAKEAWAY / RECOMMENDATION:
-- Focus core marketing budgets on Graduation (for high volume) and PhD/Master
-- customers (for high spend per customer), while using budget-friendly or
-- discount-led offers rather than premium campaigns for the Basic segment.
-- =========================================================================

SELECT 
    Education,
    COUNT(*) AS total_customers,
    ROUND(AVG(Income), 2) AS avg_income,
    ROUND(AVG(MntWines + MntFruits + MntMeatProducts + MntFishProducts + MntSweetProducts + MntGoldProds), 2) AS avg_total_spend
FROM marketing_campaign
WHERE Income IS NOT NULL
GROUP BY Education
ORDER BY avg_total_spend DESC;



-- =========================================================================
-- QUERY 2: Product Category Revenue Breakdown
-- =========================================================================
--
-- KEY FINDINGS:
-- 1. Wines Dominate Revenue: Wine is the #1 revenue driver at 680,816—making
--    up just over 50% of total product revenue across all 6 categories (1,356,988).
-- 2. Meat Products Are a Strong #2: Meat generates 373,968 (~27.6% of total
--    revenue). Together, Wines and Meat account for nearly 78% of all sales.
-- 3. Moderate Mid-Tier Categories: Gold products (98,609) and Fish (84,057)
--    bring in steady secondary revenue (~7.3% and ~6.2% respectively).
-- 4. Lowest-Performing Categories: Sweets (60,621) and Fruits (58,917) each
--    contribute less than 4.5% of total revenue.
--
-- BUSINESS TAKEAWAY / RECOMMENDATION:
-- Anchor flagship promotions and loyalty rewards around Wines and Meat
-- products to protect core revenue, and use cross-selling bundles (such as
-- pairing Wine with Sweets, Fruits, or Gold items) to lift basket size in
-- lower-performing categories.
-- =========================================================================

SELECT 
    SUM(MntWines) AS wine_revenue,
    SUM(MntMeatProducts) AS meat_revenue,
    SUM(MntGoldProds) AS gold_revenue,
    SUM(MntFishProducts) AS fish_revenue,
    SUM(MntSweetProducts) AS sweet_revenue,
    SUM(MntFruits) AS fruit_revenue
FROM marketing_campaign;



-- =========================================================================
-- QUERY 3: Sales Channel Performance
-- =========================================================================
--
-- KEY FINDINGS:
-- 1. Store Leads Volume: In-store purchases are the top channel at 12,970
--    transactions (~39.0% of the 33,291 total purchases across all four
--    channels), showing strong preference for physical retail.
-- 2. Web Is a Strong Second: Web purchases reach 9,150 (~27.5%), proving
--    digital shopping is a major secondary revenue channel.
-- 3. Catalog & Deal Purchases Trail: Catalog purchases total 5,963 (~17.9%)
--    and deal/discount purchases total 5,208 (~15.6%).
-- 4. Offline + Web Dominance: Together, in-store and web channels account
--    for two-thirds (66.5%) of all customer transactions.
--
-- BUSINESS TAKEAWAY / RECOMMENDATION:
-- Maintain strong stock, staffing, and in-store merchandising to protect
-- core store volume while investing in website UX and targeted online promos
-- to grow the 9,150 web channel—and test whether deal buyers can be
-- converted into repeat full-price store or web shoppers.
-- =========================================================================

SELECT 
    SUM(NumStorePurchases) AS store_purchases,
    SUM(NumWebPurchases) AS web_purchases,
    SUM(NumCatalogPurchases) AS catalog_purchases,
    SUM(NumDealsPurchases) AS deal_purchases
FROM marketing_campaign;




-- =========================================================================
-- QUERY 4: Campaign Conversion Analysis
-- =========================================================================
--
-- KEY FINDINGS:
-- 1. Latest Campaign Outperformed All Prior Runs: The latest campaign
--    (Response) achieved 334 acceptances (~14.9% of all 2,240 customers)—
--    more than double any previous single campaign.
-- 2. Consistent Mid-Range Campaigns (Cmp 1, 3, 4, 5): Campaigns 1, 3, 4, and
--    5 performed steadily between 144 and 167 acceptances (~6.4% to ~7.5%
--    conversion rate), with Campaign 4 leading the earlier batch at 167.
-- 3. Campaign 2 Underperformed Sharply: Campaign 2 recorded only 30
--    acceptances (~1.3% conversion), making it the weakest outreach effort.
-- 4. Overall Engagement Opportunity: Across 2,240 customers, even the best
--    campaign converted under 15%, leaving major room for tighter audience
--    targeting.
--
-- BUSINESS TAKEAWAY / RECOMMENDATION:
-- Audit the offer structure, channel mix, and targeting criteria used in the
-- latest campaign (334 acceptances) as the blueprint for future launches,
-- and review Campaign 2 (30 acceptances) to avoid repeating ineffective
-- messaging or audience mismatches.
-- =========================================================================

SELECT 
    SUM(AcceptedCmp1) AS cmp_1,
    SUM(AcceptedCmp2) AS cmp_2,
    SUM(AcceptedCmp3) AS cmp_3,
    SUM(AcceptedCmp4) AS cmp_4,
    SUM(AcceptedCmp5) AS cmp_5,
    SUM(Response) AS latest_campaign
FROM marketing_campaign;




-- =========================================================================
-- QUERY 5: Impact of Children & Teens at Home on Spending and Deal Usage
-- =========================================================================
--
-- KEY FINDINGS:
-- 1. Child-Free Households Spend More Than Double: Customers with 0 children
--    (633 customers) earn the highest average income (65,705.57) and spend
--    1,105.25 on average—more than 2.3x the spend of 1-child households
--    (474.70) and over 4.4x that of 2-child households (246.74).
-- 2. 1-Child Households Are the Largest Segment & Top Deal Seekers:
--    Households with 1 child make up the biggest group (1,117 customers)
--    and drive the highest volume of discount deal purchases (2,763 deals,
--    or ~53.6% of all deal purchases).
-- 3. Spending Drops Sharply as Household Size Grows: Moving from 0 children
--    to 2 or 3 children cuts average discretionary spending by over 75%,
--    even though average income stays around 44,600–46,700.
--
-- BUSINESS TAKEAWAY / RECOMMENDATION:
-- Target child-free households with full-price premium products (like high-end
-- wines and meats), while using family bundles, multi-buy discounts, and
-- coupon campaigns to engage 1-child and 2-child households.
-- =========================================================================

SELECT 
    (Kidhome + Teenhome) AS total_children,
    COUNT(*) AS customers,
    ROUND(AVG(Income), 2) AS avg_income,
    ROUND(AVG(MntWines + MntFruits + MntMeatProducts + MntFishProducts + MntSweetProducts + MntGoldProds), 2) AS avg_total_spend,
    SUM(NumDealsPurchases) AS total_deal_purchases
FROM marketing_campaign
WHERE Income IS NOT NULL
GROUP BY (Kidhome + Teenhome)
ORDER BY total_children;