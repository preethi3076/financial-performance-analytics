# 📈 Financial Performance & Profitability Analytics Engine

![GitHub license](https://img.shields.io/badge/License-MIT-blue.svg)
![Python 3.10+](https://img.shields.io/badge/Python-3.10%2B-brightgreen.svg)
![MySQL / Postgres](https://img.shields.io/badge/Database-MySQL%20%7C%20PostgreSQL-orange.svg)
![Financial Analysis](https://img.shields.io/badge/Financial--Ratios-DuPont%20ROE%20%7C%20Free%20Cash%20Flow-emerald.svg)
![Status](https://img.shields.io/badge/Portfolio-Production--Ready-brightgreen.svg)

> **Author:** Lenka Sri Sai Preethi  
> **Institution:** National Institute of Technology Durgapur (B.Tech Mechanical Engineering)  
> **Domain:** Financial Analytics, Corporate Business Intelligence, Solvency & Profitability Modeling  

---

## 📌 Executive Summary

This repository presents an **Enterprise Financial Performance & Profitability Intelligence Engine** analyzing 5 years of financial statements (2021–2025) across 3 distinct corporate sectors (Technology, Consumer Retail, and Energy Infrastructure).

The platform evaluates **Gross, Operating, and Net Profit Margins**, assesses solvency through **Current Ratio and Debt-to-Equity metrics**, decomposes Return on Equity via **3-Step DuPont Analysis**, and measures **Free Cash Flow (FCF) conversion**.

---

## 🚀 Key Business Findings & Metrics

1. **Revenue & Profitability Growth**:
   - Analyzed 5-year financial statements showing Apex Tech Solutions expanding revenue from **$10.0M to $15.74M (+57.4% cumulative growth)** while maintaining a **65.0% Gross Margin** and **20.85% Net Profit Margin**.
2. **DuPont ROE Decomposition**:
   - Discovered that Return on Equity reached **25.09%**, driven organically by **Profitability (Net Profit Margin 20.85%)** and **Asset Efficiency (0.80x Turnover)** rather than high financial leverage (1.51x Equity Multiplier).
3. **Liquidity & Solvency Risk Assessment**:
   - Verified robust liquidity with a **2.43x Current Ratio** (well above the 1.5x risk threshold) and a low **0.45x Debt-to-Equity ratio**.

---

## 🛠️ Repository Architecture

```
project 2 github/
├── sql/
│   ├── 01_financial_schema.sql        # Income Statement, Balance Sheet, & Cash Flow Star Schema
│   ├── 02_profitability_ratios.sql    # Gross, Operating, & Net Margin CTEs
│   ├── 03_liquidity_leverage_ratios.sql# Current Ratio & Debt-to-Equity Solvency Queries
│   ├── 04_dupont_roe_decomposition.sql# 3-Step DuPont ROE Breakdown CTEs
│   └── 05_cash_flow_free_cash_flow.sql# Operating & Free Cash Flow (FCF) Conversion
├── python/
│   ├── generate_financial_data.py    # 5-Year Financial Statement Generator (2021-2025)
│   └── financial_ratio_engine.py      # Python Financial Ratio & Margin Variance Calculator
├── dashboard/
│   ├── index.html                     # Live Financial Performance Dashboard App
│   ├── styles.css                     # Dark-mode Glassmorphism Design System
│   └── app.js                         # Chart.js Visualizer, Profitability Simulator, SQL Inspector
└── FINANCIAL_MEMO.md                  # Executive Corporate Financial Report
```

---

## 💻 How to Run Locally

### 1. Clone the Repository
```bash
git clone https://github.com/your-username/financial-performance-analytics.git
cd financial-performance-analytics
```

### 2. Generate Datasets & Compute Ratios
```bash
python python/generate_financial_data.py
python python/financial_ratio_engine.py
```

### 3. Launch Dashboard
Double-click `dashboard/index.html` in Chrome, Edge, or Firefox.

---

## 📄 License
This project is open-source under the MIT License.
