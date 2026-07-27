// ===================================================================
// PROJECT: Financial Performance & Profitability Analytics Engine
// AUTHOR: Lenka Sri Sai Preethi (NIT Durgapur)
// FILE: app.js
// ===================================================================

document.addEventListener('DOMContentLoaded', () => {
    initTabNavigation();
    initCharts();
    initSimulator();
    loadSqlQuery('profitability');
});

// -------------------------------------------------------------------
// 1. TAB NAVIGATION
// -------------------------------------------------------------------
function initTabNavigation() {
    const tabs = document.querySelectorAll('.nav-tab');
    const panes = document.querySelectorAll('.tab-pane');

    tabs.forEach(tab => {
        tab.addEventListener('click', () => {
            tabs.forEach(t => t.classList.remove('active'));
            panes.forEach(p => p.classList.remove('active'));

            tab.classList.add('active');
            const targetId = `tab-${tab.getAttribute('data-tab')}`;
            document.getElementById(targetId).classList.add('active');
        });
    });
}

// -------------------------------------------------------------------
// 2. CHARTS INITIALIZATION
// -------------------------------------------------------------------
function initCharts() {
    // 2.1 Revenue & Net Income 5-Year Trajectory
    const ctxRevenue = document.getElementById('chart-revenue-income').getContext('2d');
    new Chart(ctxRevenue, {
        type: 'line',
        data: {
            labels: ['2021', '2022', '2023', '2024', '2025'],
            datasets: [
                {
                    label: 'Total Revenue ($M)',
                    data: [10.0, 11.2, 12.54, 14.05, 15.74],
                    borderColor: '#06b6d4',
                    backgroundColor: 'rgba(6, 182, 212, 0.15)',
                    fill: true,
                    tension: 0.3,
                    borderWidth: 3
                },
                {
                    label: 'Net Income ($M)',
                    data: [2.08, 2.33, 2.61, 2.93, 3.28],
                    borderColor: '#10b981',
                    tension: 0.3,
                    borderWidth: 3
                }
            ]
        },
        options: {
            responsive: true, maintainAspectRatio: false,
            plugins: { legend: { labels: { color: '#9ca3af' } } },
            scales: {
                x: { ticks: { color: '#9ca3af' }, grid: { color: 'rgba(255,255,255,0.05)' } },
                y: { ticks: { color: '#9ca3af' }, grid: { color: 'rgba(255,255,255,0.05)' } }
            }
        }
    });

    // 2.2 Sector Margin Comparison
    const ctxSector = document.getElementById('chart-sector-margins').getContext('2d');
    new Chart(ctxSector, {
        type: 'bar',
        data: {
            labels: ['Apex Tech (Software)', 'Global Retail', 'Vanguard Energy'],
            datasets: [
                {
                    label: 'Gross Margin %',
                    data: [65.0, 32.0, 45.0],
                    backgroundColor: 'rgba(6, 182, 212, 0.7)'
                },
                {
                    label: 'Net Profit Margin %',
                    data: [20.85, 8.40, 14.20],
                    backgroundColor: 'rgba(16, 185, 129, 0.8)'
                }
            ]
        },
        options: {
            responsive: true, maintainAspectRatio: false,
            plugins: { legend: { labels: { color: '#9ca3af' } } },
            scales: {
                x: { ticks: { color: '#9ca3af' }, grid: { color: 'rgba(255,255,255,0.05)' } },
                y: { ticks: { color: '#9ca3af' }, grid: { color: 'rgba(255,255,255,0.05)' } }
            }
        }
    });

    // 2.3 Margin Trends (2021-2025)
    const ctxMargins = document.getElementById('chart-margin-trends').getContext('2d');
    new Chart(ctxMargins, {
        type: 'line',
        data: {
            labels: ['2021', '2022', '2023', '2024', '2025'],
            datasets: [
                { label: 'Gross Margin %', data: [65.0, 65.0, 65.0, 65.0, 65.0], borderColor: '#06b6d4', tension: 0.2 },
                { label: 'Operating Margin %', data: [30.0, 30.0, 30.0, 30.0, 30.0], borderColor: '#8b5cf6', tension: 0.2 },
                { label: 'Net Profit Margin %', data: [20.85, 20.85, 20.85, 20.85, 20.85], borderColor: '#10b981', tension: 0.2 }
            ]
        },
        options: {
            responsive: true, maintainAspectRatio: false,
            plugins: { legend: { labels: { color: '#9ca3af' } } },
            scales: {
                x: { ticks: { color: '#9ca3af' }, grid: { color: 'rgba(255,255,255,0.05)' } },
                y: { ticks: { color: '#9ca3af' }, grid: { color: 'rgba(255,255,255,0.05)' } }
            }
        }
    });

    // 2.4 Cash Conversion
    const ctxCash = document.getElementById('chart-cash-conversion').getContext('2d');
    new Chart(ctxCash, {
        type: 'bar',
        data: {
            labels: ['2021', '2022', '2023', '2024', '2025'],
            datasets: [
                { label: 'Net Income ($M)', data: [2.08, 2.33, 2.61, 2.93, 3.28], backgroundColor: 'rgba(139, 92, 246, 0.6)' },
                { label: 'Free Cash Flow ($M)', data: [0.89, 1.18, 1.50, 1.86, 2.26], backgroundColor: 'rgba(16, 185, 129, 0.8)' }
            ]
        },
        options: {
            responsive: true, maintainAspectRatio: false,
            plugins: { legend: { labels: { color: '#9ca3af' } } },
            scales: {
                x: { ticks: { color: '#9ca3af' }, grid: { color: 'rgba(255,255,255,0.05)' } },
                y: { ticks: { color: '#9ca3af' }, grid: { color: 'rgba(255,255,255,0.05)' } }
            }
        }
    });
}

// -------------------------------------------------------------------
// 3. PROFITABILITY SIMULATOR
// -------------------------------------------------------------------
function initSimulator() {
    const sCogs = document.getElementById('slider-cogs');
    const sRevGrowth = document.getElementById('slider-rev-growth');

    function updateSimulation() {
        const cogsReductionPct = parseFloat(sCogs.value);
        const revGrowthPct = parseFloat(sRevGrowth.value);

        document.getElementById('val-cogs').innerText = `${cogsReductionPct}%`;
        document.getElementById('val-rev-growth').innerText = `${revGrowthPct}%`;

        const baseRev2025 = 15735193.60;
        const baseNetInc2025 = 3280808.42;

        const projRev = baseRev2025 * (1 + (revGrowthPct / 100));
        const cogsSavings = (baseRev2025 * 0.35) * (cogsReductionPct / 100);
        const projNetIncome = Math.round(baseNetInc2025 * (1 + (revGrowthPct / 100)) + cogsSavings);
        const projNetMargin = ((projNetIncome / projRev) * 100).toFixed(1);
        const incrementalProfit = Math.round(projNetIncome - baseNetInc2025);

        document.getElementById('sim-net-income-output').innerText = `$${projNetIncome.toLocaleString()}`;
        document.getElementById('sim-net-margin-output').innerText = `${projNetMargin}%`;
        document.getElementById('sim-incremental-output').innerText = `+$${incrementalProfit.toLocaleString()}`;
    }

    sCogs.addEventListener('input', updateSimulation);
    sRevGrowth.addEventListener('input', updateSimulation);
}

// -------------------------------------------------------------------
// 4. SQL LAB VIEWER
// -------------------------------------------------------------------
const sqlQueries = {
    profitability: `-- 02_profitability_ratios.sql
WITH margin_base AS (
    SELECT c.company_name, i.fiscal_year, i.total_revenue, i.gross_profit, i.operating_income_ebit, i.net_income
    FROM fact_income_statement i JOIN dim_companies c ON i.company_id = c.company_id
)
SELECT company_name, fiscal_year,
    ROUND(100.0 * gross_profit / total_revenue, 2) AS gross_margin_pct,
    ROUND(100.0 * operating_income_ebit / total_revenue, 2) AS operating_margin_pct,
    ROUND(100.0 * net_income / total_revenue, 2) AS net_profit_margin_pct
FROM margin_base ORDER BY company_name, fiscal_year ASC;`,

    liquidity: `-- 03_liquidity_leverage_ratios.sql
WITH balance_sheet_metrics AS (
    SELECT c.company_name, b.fiscal_year, b.total_current_assets, b.total_current_liabilities,
        (b.short_term_debt + b.long_term_debt) AS total_debt, b.stockholders_equity
    FROM fact_balance_sheet b JOIN dim_companies c ON b.company_id = c.company_id
)
SELECT company_name, fiscal_year,
    ROUND(total_current_assets / total_current_liabilities, 2) AS current_ratio,
    ROUND(total_debt / stockholders_equity, 2) AS debt_to_equity_ratio
FROM balance_sheet_metrics;`,

    dupont: `-- 04_dupont_roe_decomposition.sql
WITH dupont_base AS (
    SELECT c.company_name, i.fiscal_year, i.net_income, i.total_revenue, b.total_assets, b.stockholders_equity
    FROM fact_income_statement i JOIN fact_balance_sheet b ON i.company_id = b.company_id AND i.fiscal_year = b.fiscal_year
    JOIN dim_companies c ON i.company_id = c.company_id
)
SELECT company_name, fiscal_year,
    ROUND(100.0 * net_income / total_revenue, 2) AS net_profit_margin_pct,
    ROUND(total_revenue / total_assets, 2) AS asset_turnover_ratio,
    ROUND(total_assets / stockholders_equity, 2) AS equity_multiplier,
    ROUND(100.0 * (net_income / total_revenue) * (total_revenue / total_assets) * (total_assets / stockholders_equity), 2) AS dupont_roe_pct
FROM dupont_base;`,

    cashflow: `-- 05_cash_flow_free_cash_flow.sql
WITH cash_flow_base AS (
    SELECT c.company_name, cf.fiscal_year, i.net_income, cf.operating_cash_flow, cf.capital_expenditures,
        (cf.operating_cash_flow - cf.capital_expenditures) AS free_cash_flow
    FROM fact_cash_flow cf JOIN fact_income_statement i ON cf.company_id = i.company_id AND cf.fiscal_year = i.fiscal_year
    JOIN dim_companies c ON cf.company_id = c.company_id
)
SELECT company_name, fiscal_year,
    ROUND(100.0 * free_cash_flow / net_income, 2) AS fcf_conversion_pct
FROM cash_flow_base;`
};

function loadSqlQuery(key) {
    document.querySelectorAll('.sql-btn').forEach(btn => btn.classList.remove('active'));
    event.target.classList.add('active');
    document.getElementById('sql-code-display').innerText = sqlQueries[key];
}

// -------------------------------------------------------------------
// 5. MODAL CONTROLS
// -------------------------------------------------------------------
function openMemoModal() { document.getElementById('memo-modal').classList.add('active'); }
function closeMemoModal() { document.getElementById('memo-modal').classList.remove('active'); }
