-- ===================================================================
-- PROJECT: Financial Performance & Profitability Analytics Engine
-- AUTHOR: Lenka Sri Sai Preethi (NIT Durgapur)
-- FILE: 02_profitability_ratios.sql
-- DESCRIPTION: Gross, Operating, and Net Profit Margin Trends with YoY Growth CTEs
-- ===================================================================

USE corporate_financials;

-- -------------------------------------------------------------------
-- PROFITABILITY MARGIN ANALYSIS
-- Goal: Calculate Gross Margin %, Operating Margin %, and Net Profit Margin %
-- across 5 fiscal years (2021 - 2025) along with YoY Revenue Growth.
-- -------------------------------------------------------------------

WITH margin_base AS (
    SELECT 
        c.company_name,
        i.fiscal_year,
        i.total_revenue,
        i.gross_profit,
        i.operating_income_ebit,
        i.net_income,
        LAG(i.total_revenue) OVER (PARTITION BY i.company_id ORDER BY i.fiscal_year) AS prior_year_revenue
    FROM fact_income_statement i
    JOIN dim_companies c ON i.company_id = c.company_id
),
margin_ratios AS (
    SELECT 
        company_name,
        fiscal_year,
        total_revenue,
        gross_profit,
        net_income,
        -- Gross Margin % = Gross Profit / Revenue
        ROUND(100.0 * gross_profit / total_revenue, 2) AS gross_margin_pct,
        -- Operating Margin % = EBIT / Revenue
        ROUND(100.0 * operating_income_ebit / total_revenue, 2) AS operating_margin_pct,
        -- Net Profit Margin % = Net Income / Revenue
        ROUND(100.0 * net_income / total_revenue, 2) AS net_profit_margin_pct,
        -- YoY Revenue Growth %
        ROUND(100.0 * (total_revenue - prior_year_revenue) / prior_year_revenue, 2) AS yoy_revenue_growth_pct
    FROM margin_base
)
SELECT 
    company_name,
    fiscal_year,
    CONCAT('$', FORMAT(total_revenue / 1000000, 2), 'M') AS revenue_usd,
    gross_margin_pct,
    operating_margin_pct,
    net_profit_margin_pct,
    COALESCE(yoy_revenue_growth_pct, 0.0) AS yoy_revenue_growth_pct,
    CASE 
        WHEN net_profit_margin_pct >= 20.0 THEN 'High Profitability'
        WHEN net_profit_margin_pct BETWEEN 10.0 AND 19.9 THEN 'Moderate Profitability'
        ELSE 'Low Margin Risk'
    END AS margin_health_category
FROM margin_ratios
ORDER BY company_name, fiscal_year ASC;
