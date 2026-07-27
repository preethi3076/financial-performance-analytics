# ===================================================================
# PROJECT: Financial Performance & Profitability Analytics Engine
# AUTHOR: Lenka Sri Sai Preethi (NIT Durgapur)
# FILE: generate_financial_data.py
# DESCRIPTION: Generates 5-year corporate financial statements (2021-2025).
# ===================================================================

import os
import csv
import json

def generate_financial_dataset():
    print("Generating corporate financial statement dataset (2021-2025)...")
    
    output_dir = os.path.dirname(os.path.abspath(__file__))
    data_dir = os.path.join(output_dir, "data")
    os.makedirs(data_dir, exist_ok=True)
    
    companies = [
        {"company_id": "CMP_101", "company_name": "Apex Tech Solutions", "sector": "Technology", "industry": "Software & Cloud Services"},
        {"company_id": "CMP_102", "company_name": "Global Consumer Retail", "sector": "Consumer Goods", "industry": "Omnichannel Retail"},
        {"company_id": "CMP_103", "company_name": "Vanguard Energy Corp", "sector": "Energy & Infrastructure", "industry": "Renewables & Utilities"}
    ]
    
    years = [2021, 2022, 2023, 2024, 2025]
    
    income_statements = []
    balance_sheets = []
    cash_flows = []
    
    # Financial Statement Data Definitions across 5 years
    base_data = {
        "CMP_101": { # High Margin Tech Company
            "base_rev": 10000000.0, "rev_growth": 0.12, "gross_margin": 0.65, "opex_ratio": 0.35,
            "cash": 4000000.0, "ar": 2000000.0, "inv": 500000.0, "ppe": 6000000.0,
            "ap": 1200000.0, "st_debt": 500000.0, "lt_debt": 2500000.0, "equity": 8300000.0,
            "ocf_ratio": 1.15, "capex_ratio": 0.15
        },
        "CMP_102": { # Retail Company (Higher volume, lower gross margin)
            "base_rev": 25000000.0, "rev_growth": 0.08, "gross_margin": 0.32, "opex_ratio": 0.22,
            "cash": 3000000.0, "ar": 3500000.0, "inv": 6000000.0, "ppe": 12000000.0,
            "ap": 4500000.0, "st_debt": 1500000.0, "lt_debt": 6500000.0, "equity": 12000000.0,
            "ocf_ratio": 0.95, "capex_ratio": 0.25
        },
        "CMP_103": { # Capital Intensive Energy Company
            "base_rev": 18000000.0, "rev_growth": 0.06, "gross_margin": 0.45, "opex_ratio": 0.25,
            "cash": 2500000.0, "ar": 2800000.0, "inv": 2000000.0, "ppe": 22000000.0,
            "ap": 3000000.0, "st_debt": 2000000.0, "lt_debt": 11000000.0, "equity": 13300000.0,
            "ocf_ratio": 1.05, "capex_ratio": 0.45
        }
    }
    
    for comp in companies:
        cid = comp["company_id"]
        cfg = base_data[cid]
        curr_rev = cfg["base_rev"]
        
        for yr_idx, yr in enumerate(years):
            rev = round(curr_rev * ((1 + cfg["rev_growth"]) ** yr_idx), 2)
            cogs = round(rev * (1 - cfg["gross_margin"]), 2)
            gp = round(rev - cogs, 2)
            opex = round(rev * cfg["opex_ratio"], 2)
            ebit = round(gp - opex, 2)
            interest = round(ebit * 0.12, 2)
            tax = round((ebit - interest) * 0.21, 2)
            net_inc = round(ebit - interest - tax, 2)
            
            income_statements.append({
                "statement_id": f"INC_{cid}_{yr}",
                "company_id": cid,
                "fiscal_year": yr,
                "fiscal_quarter": "FY",
                "total_revenue": rev,
                "cost_of_goods_sold": cogs,
                "gross_profit": gp,
                "operating_expenses": opex,
                "operating_income_ebit": ebit,
                "interest_expense": interest,
                "tax_expense": tax,
                "net_income": net_inc
            })
            
            # Balance Sheet Growth
            scale = (1 + (cfg["rev_growth"] * 0.5)) ** yr_idx
            cash = round(cfg["cash"] * scale, 2)
            ar = round(cfg["ar"] * scale, 2)
            inv = round(cfg["inv"] * scale, 2)
            curr_assets = round(cash + ar + inv, 2)
            ppe = round(cfg["ppe"] * scale, 2)
            tot_assets = round(curr_assets + ppe, 2)
            
            ap = round(cfg["ap"] * scale, 2)
            st_debt = round(cfg["st_debt"] * scale, 2)
            curr_liab = round(ap + st_debt, 2)
            lt_debt = round(cfg["lt_debt"] * scale, 2)
            tot_liab = round(curr_liab + lt_debt, 2)
            equity = round(tot_assets - tot_liab, 2)
            
            balance_sheets.append({
                "balance_sheet_id": f"BAL_{cid}_{yr}",
                "company_id": cid,
                "fiscal_year": yr,
                "cash_and_equivalents": cash,
                "accounts_receivable": ar,
                "inventory": inv,
                "total_current_assets": curr_assets,
                "property_plant_equipment": ppe,
                "total_assets": tot_assets,
                "accounts_payable": ap,
                "short_term_debt": st_debt,
                "total_current_liabilities": curr_liab,
                "long_term_debt": lt_debt,
                "total_liabilities": tot_liab,
                "stockholders_equity": equity
            })
            
            # Cash Flow Statement
            ocf = round(net_inc * cfg["ocf_ratio"], 2)
            capex = round(rev * cfg["capex_ratio"], 2)
            fcf = round(ocf - capex, 2)
            fcf_fin = round(-1 * (net_inc * 0.3), 2)
            
            cash_flows.append({
                "cash_flow_id": f"CASH_{cid}_{yr}",
                "company_id": cid,
                "fiscal_year": yr,
                "operating_cash_flow": ocf,
                "capital_expenditures": capex,
                "free_cash_flow": fcf,
                "financing_cash_flow": fcf_fin
            })

    # Export CSVs
    def export_csv(fname, rows):
        with open(os.path.join(data_dir, fname), "w", newline="", encoding="utf-8") as f:
            writer = csv.DictWriter(f, fieldnames=rows[0].keys())
            writer.writeheader()
            writer.writerows(rows)

    export_csv("dim_companies.csv", companies)
    export_csv("income_statements.csv", income_statements)
    export_csv("balance_sheets.csv", balance_sheets)
    export_csv("cash_flows.csv", cash_flows)

    # JSON summary
    summary_json = {
        "dataset_name": "Corporate Financial Statement Analytics",
        "companies_tracked": len(companies),
        "years_tracked": "2021-2025",
        "total_records": len(income_statements) * 3,
        "apex_tech_2025_revenue": income_statements[4]["total_revenue"],
        "apex_tech_2025_net_income": income_statements[4]["net_income"]
    }
    with open(os.path.join(data_dir, "financial_summary.json"), "w", encoding="utf-8") as f:
        json.dump(summary_json, f, indent=2)

    print("Successfully generated financial statements!")

if __name__ == "__main__":
    generate_financial_dataset()
