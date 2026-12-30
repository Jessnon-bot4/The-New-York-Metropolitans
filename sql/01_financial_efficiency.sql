 -- The New York Metropolitans
-- Research Question 06: Financial Efficiency
-- Database: PostgreSQL
-- Analysis period: 1985-2026
-- Inflation base year: 2025
-- Inflation-adjusted values remain NULL when CPI is unavailable.

WITH financial_data AS (
    SELECT
        a."Year" AS season,
        a."W" AS wins,
        a."L" AS losses,
        NULLIF(REPLACE(REPLACE(TRIM(a."Est. Payroll"), '$', ''), ',', ''), '')::numeric AS nominal_payroll,
        c."Annual" AS annual_cpi
    FROM public.mets_historical_attendance_raw AS a
    LEFT JOIN public.us_annual_cpi AS c
        ON a."Year" = c."Year"
    WHERE a."Year" BETWEEN 1985 AND 2026
)
SELECT
    season,
    wins,
    losses,
    ROUND(100.0 * wins / NULLIF(wins + losses, 0), 2) AS winning_percentage,
    nominal_payroll,
    annual_cpi,
    ROUND(nominal_payroll * 321.943 / NULLIF(annual_cpi, 0), 2) AS adjusted_payroll,
    ROUND(nominal_payroll / NULLIF(wins, 0), 2) AS nominal_cost_per_win,
    ROUND(nominal_payroll * 321.943 / NULLIF(annual_cpi, 0) / NULLIF(wins, 0), 2) AS adjusted_cost_per_win
FROM financial_data
ORDER BY season;
