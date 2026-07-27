-- ===================================================================
-- PROJECT: Financial Performance & Profitability Analytics Engine
-- AUTHOR: Lenka Sri Sai Preethi (NIT Durgapur)
-- FILE: 05_cash_flow_free_cash_flow.sql
-- DESCRIPTION: Operating Cash Flow & Free Cash Flow (FCF) Conversion Analysis
-- ===================================================================

USE corporate_financials;

-- -------------------------------------------------------------------
-- FREE CASH FLOW & CASH CONVERSION QUERY
-- Goal: Calculate Free Cash Flow (FCF = OCF - CapEx) and FCF-to-Net Income Conversion Ratio
-- -------------------------------------------------------------------

WITH cash_flow_base AS (
    SELECT 
        c.company_name,
        cf.fiscal_year,
        i.net_income,
        cf.operating_cash_flow,
        cf.capital_expenditures,
        (cf.operating_cash_flow - cf.capital_expenditures) AS free_cash_flow
    FROM fact_cash_flow cf
    JOIN fact_income_statement i ON cf.company_id = i.company_id AND cf.fiscal_year = i.fiscal_year
    JOIN dim_companies c ON cf.company_id = c.company_id
)
SELECT 
    company_name,
    fiscal_year,
    CONCAT('$', FORMAT(net_income / 1000000, 2), 'M') AS net_income_usd,
    CONCAT('$', FORMAT(operating_cash_flow / 1000000, 2), 'M') AS operating_cash_flow_usd,
    CONCAT('$', FORMAT(capital_expenditures / 1000000, 2), 'M') AS capex_usd,
    CONCAT('$', FORMAT(free_cash_flow / 1000000, 2), 'M') AS free_cash_flow_usd,
    -- FCF Conversion Ratio = Free Cash Flow / Net Income (Target: >= 1.0)
    ROUND(100.0 * free_cash_flow / net_income, 2) AS fcf_conversion_pct,
    CASE 
        WHEN (free_cash_flow / net_income) >= 1.0 THEN 'Strong Cash Generator (High Quality Earnings)'
        WHEN (free_cash_flow / net_income) BETWEEN 0.5 AND 0.99 THEN 'Moderate Cash Generation'
        ELSE 'Capital Intensive / Low Cash Conversion'
    END AS cash_quality_rating
FROM cash_flow_base
ORDER BY company_name, fiscal_year ASC;
