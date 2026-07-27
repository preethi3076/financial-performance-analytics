-- ===================================================================
-- PROJECT: Financial Performance & Profitability Analytics Engine
-- AUTHOR: Lenka Sri Sai Preethi (NIT Durgapur)
-- FILE: 01_financial_schema.sql
-- DESCRIPTION: Relational Star Schema for Corporate Financial Statements
-- ===================================================================

CREATE DATABASE IF NOT EXISTS corporate_financials;
USE corporate_financials;

-- -------------------------------------------------------------------
-- 1. DIMENSION TABLE: Companies & Business Segments
-- -------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS dim_companies (
    company_id VARCHAR(20) PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    sector VARCHAR(50) NOT NULL,            -- Technology, Consumer Goods, Energy, Healthcare
    industry VARCHAR(50) NOT NULL,
    fiscal_currency VARCHAR(10) DEFAULT 'USD'
);

-- -------------------------------------------------------------------
-- 2. FACT TABLE: Income Statement (P&L)
-- -------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS fact_income_statement (
    statement_id VARCHAR(50) PRIMARY KEY,
    company_id VARCHAR(20) NOT NULL,
    fiscal_year INT NOT NULL,
    fiscal_quarter VARCHAR(5) DEFAULT 'FY',
    total_revenue DECIMAL(15, 2) NOT NULL,
    cost_of_goods_sold DECIMAL(15, 2) NOT NULL, -- COGS
    gross_profit DECIMAL(15, 2) NOT NULL,
    operating_expenses DECIMAL(15, 2) NOT NULL, -- OPEX (R&D, SG&A)
    operating_income_ebit DECIMAL(15, 2) NOT NULL,
    interest_expense DECIMAL(15, 2) NOT NULL,
    tax_expense DECIMAL(15, 2) NOT NULL,
    net_income DECIMAL(15, 2) NOT NULL,
    FOREIGN KEY (company_id) REFERENCES dim_companies(company_id)
);

-- -------------------------------------------------------------------
-- 3. FACT TABLE: Balance Sheet
-- -------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS fact_balance_sheet (
    balance_sheet_id VARCHAR(50) PRIMARY KEY,
    company_id VARCHAR(20) NOT NULL,
    fiscal_year INT NOT NULL,
    cash_and_equivalents DECIMAL(15, 2) NOT NULL,
    accounts_receivable DECIMAL(15, 2) NOT NULL,
    inventory DECIMAL(15, 2) NOT NULL,
    total_current_assets DECIMAL(15, 2) NOT NULL,
    property_plant_equipment DECIMAL(15, 2) NOT NULL, -- PPE
    total_assets DECIMAL(15, 2) NOT NULL,
    accounts_payable DECIMAL(15, 2) NOT NULL,
    short_term_debt DECIMAL(15, 2) NOT NULL,
    total_current_liabilities DECIMAL(15, 2) NOT NULL,
    long_term_debt DECIMAL(15, 2) NOT NULL,
    total_liabilities DECIMAL(15, 2) NOT NULL,
    stockholders_equity DECIMAL(15, 2) NOT NULL,
    FOREIGN KEY (company_id) REFERENCES dim_companies(company_id)
);

-- -------------------------------------------------------------------
-- 4. FACT TABLE: Cash Flow Statement
-- -------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS fact_cash_flow (
    cash_flow_id VARCHAR(50) PRIMARY KEY,
    company_id VARCHAR(20) NOT NULL,
    fiscal_year INT NOT NULL,
    operating_cash_flow DECIMAL(15, 2) NOT NULL,  -- OCF
    capital_expenditures DECIMAL(15, 2) NOT NULL, -- CapEx
    free_cash_flow DECIMAL(15, 2) NOT NULL,       -- FCF = OCF - CapEx
    financing_cash_flow DECIMAL(15, 2) NOT NULL,
    FOREIGN KEY (company_id) REFERENCES dim_companies(company_id)
);

-- INDEXES FOR FINANCIAL QUERY OPTIMIZATION
CREATE INDEX idx_income_company_year ON fact_income_statement(company_id, fiscal_year);
CREATE INDEX idx_balance_company_year ON fact_balance_sheet(company_id, fiscal_year);
CREATE INDEX idx_cash_company_year ON fact_cash_flow(company_id, fiscal_year);
