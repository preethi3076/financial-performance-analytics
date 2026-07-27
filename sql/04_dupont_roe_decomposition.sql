-- ===================================================================
-- PROJECT: Financial Performance & Profitability Analytics Engine
-- AUTHOR: Lenka Sri Sai Preethi (NIT Durgapur)
-- FILE: 04_dupont_roe_decomposition.sql
-- DESCRIPTION: 3-Step DuPont Analysis decomposing Return on Equity (ROE)
-- ===================================================================

USE corporate_financials;

-- -------------------------------------------------------------------
-- 3-STEP DUPONT ROE ANALYSIS QUERY
-- ROE = Net Profit Margin (Profitability) * Asset Turnover (Efficiency) * Equity Multiplier (Leverage)
-- -------------------------------------------------------------------

WITH dupont_base AS (
    SELECT 
        c.company_name,
        i.fiscal_year,
        i.net_income,
        i.total_revenue,
        b.total_assets,
        b.stockholders_equity
    FROM fact_income_statement i
    JOIN fact_balance_sheet b ON i.company_id = b.company_id AND i.fiscal_year = b.fiscal_year
    JOIN dim_companies c ON i.company_id = c.company_id
)
SELECT 
    company_name,
    fiscal_year,
    -- Step 1: Net Profit Margin = Net Income / Revenue
    ROUND(100.0 * net_income / total_revenue, 2) AS net_profit_margin_pct,
    -- Step 2: Asset Turnover = Revenue / Total Assets
    ROUND(total_revenue / total_assets, 2) AS asset_turnover_ratio,
    -- Step 3: Equity Multiplier = Total Assets / Stockholders' Equity
    ROUND(total_assets / stockholders_equity, 2) AS equity_multiplier,
    -- Total DuPont Return on Equity (ROE %)
    ROUND(100.0 * (net_income / total_revenue) * (total_revenue / total_assets) * (total_assets / stockholders_equity), 2) AS dupont_roe_pct,
    CASE 
        WHEN (net_income / total_revenue) >= 0.15 AND (total_revenue / total_assets) >= 0.8 THEN 'High-Quality Organic ROE (High Margins & Efficiency)'
        WHEN (total_assets / stockholders_equity) >= 3.0 THEN 'Leverage-Driven ROE (High Debt Risk)'
        ELSE 'Balanced ROE'
    END AS roe_driver_type
FROM dupont_base
ORDER BY company_name, fiscal_year ASC;
