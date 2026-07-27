-- ===================================================================
-- PROJECT: Financial Performance & Profitability Analytics Engine
-- AUTHOR: Lenka Sri Sai Preethi (NIT Durgapur)
-- FILE: 03_liquidity_leverage_ratios.sql
-- DESCRIPTION: Liquidity (Current Ratio) & Leverage (Debt-to-Equity) Risk Metrics
-- ===================================================================

USE corporate_financials;

-- -------------------------------------------------------------------
-- LIQUIDITY & LEVERAGE SOLVENCY QUERY
-- Evaluates Balance Sheet risk metrics:
-- Current Ratio = Current Assets / Current Liabilities
-- Debt-to-Equity = Total Debt / Stockholders' Equity
-- -------------------------------------------------------------------

WITH balance_sheet_metrics AS (
    SELECT 
        c.company_name,
        b.fiscal_year,
        b.total_current_assets,
        b.total_current_liabilities,
        (b.short_term_debt + b.long_term_debt) AS total_debt,
        b.stockholders_equity,
        b.total_assets
    FROM fact_balance_sheet b
    JOIN dim_companies c ON b.company_id = c.company_id
)
SELECT 
    company_name,
    fiscal_year,
    -- Current Ratio (Target: > 1.5x)
    ROUND(total_current_assets / total_current_liabilities, 2) AS current_ratio,
    -- Debt-to-Equity Ratio (Target: < 1.5)
    ROUND(total_debt / stockholders_equity, 2) AS debt_to_equity_ratio,
    -- Total Debt to Assets Ratio
    ROUND(100.0 * total_debt / total_assets, 2) AS debt_to_assets_pct,
    CASE 
        WHEN (total_current_assets / total_current_liabilities) >= 1.5 AND (total_debt / stockholders_equity) <= 1.0 THEN 'Strong Financial Structure'
        WHEN (total_current_assets / total_current_liabilities) < 1.0 THEN 'Liquidity Risk (Short-Term Debt Pressure)'
        WHEN (total_debt / stockholders_equity) > 2.0 THEN 'High Financial Leverage Risk'
        ELSE 'Moderate Solvency'
    END AS financial_risk_rating
FROM balance_sheet_metrics
ORDER BY company_name, fiscal_year ASC;
