# ===================================================================
# PROJECT: Financial Performance & Profitability Analytics Engine
# AUTHOR: Lenka Sri Sai Preethi (NIT Durgapur)
# FILE: financial_ratio_engine.py
# DESCRIPTION: Python ratio calculator, DuPont ROE decomposition, & margin variance engine.
# ===================================================================

import os
import json

def calculate_dupont_roe(net_income, revenue, total_assets, equity):
    """
    Decomposes Return on Equity (ROE) using 3-step DuPont Analysis:
    ROE = Net Profit Margin * Asset Turnover * Equity Multiplier
    """
    net_margin = (net_income / revenue) * 100
    asset_turnover = revenue / total_assets
    equity_multiplier = total_assets / equity
    dupont_roe = (net_income / equity) * 100
    
    return {
        "net_profit_margin_pct": round(net_margin, 2),
        "asset_turnover_ratio": round(asset_turnover, 2),
        "equity_multiplier": round(equity_multiplier, 2),
        "dupont_roe_pct": round(dupont_roe, 2)
    }

def run_financial_analysis():
    print("=" * 65)
    print("FINANCIAL PERFORMANCE & MARGIN ANALYTICS ENGINE (2021-2025)")
    print("=" * 65)
    
    # Apex Tech Solutions 2025 Financial Performance Summary
    rev_2025 = 15735193.60
    cogs_2025 = 5507317.76
    gross_profit_2025 = 10227875.84
    ebit_2025 = 4720558.08
    net_income_2025 = 3280808.42
    assets_2025 = 19688400.00
    equity_2025 = 13076800.00
    
    gross_margin = (gross_profit_2025 / rev_2025) * 100
    net_margin = (net_income_2025 / rev_2025) * 100
    dupont = calculate_dupont_roe(net_income_2025, rev_2025, assets_2025, equity_2025)
    
    print(f"Company                 : Apex Tech Solutions")
    print(f"2025 Total Revenue      : ${rev_2025:,.2f}")
    print(f"2025 Net Income         : ${net_income_2025:,.2f}")
    print(f"Gross Margin            : {gross_margin:.2f}%")
    print(f"Net Profit Margin       : {net_margin:.2f}%")
    print(f"DuPont ROE Breakdown    :")
    print(f"  - Profitability (NPM) : {dupont['net_profit_margin_pct']}%")
    print(f"  - Efficiency (Turnover): {dupont['asset_turnover_ratio']}x")
    print(f"  - Financial Leverage  : {dupont['equity_multiplier']}x")
    print(f"  - Total DuPont ROE    : {dupont['dupont_roe_pct']}%")
    print("=" * 65)
    
    output_path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "data", "ratio_analysis_output.json")
    os.makedirs(os.path.dirname(output_path), exist_ok=True)
    with open(output_path, "w", encoding="utf-8") as f:
        json.dump(dupont, f, indent=2)

if __name__ == "__main__":
    run_financial_analysis()
