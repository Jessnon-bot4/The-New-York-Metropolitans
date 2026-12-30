# The New York Metropolitans

*An Analytical Investigation of the Underdog Paradox (1962–2026)*

**[View the Interactive Tableau Dashboard](https://public.tableau.com/app/profile/jess.d.2149/viz/TheNewYorkMetropolitans/IllustratedEntrance)**

## Project Overview

This project examines 65 seasons of New York Mets history to investigate the relationship between competitive performance, fan attendance, financial investment, and individual player contributions.

Using historical and contemporary baseball data, the investigation explores whether traditional measures of success fully capture the performance, resilience, and evolution of the franchise.

## Tools & Technologies

- **SQL (PostgreSQL):** Data cleaning, transformation, validation, and analysis
- **Python:** Web scraping and data acquisition
- **Excel:** Research documentation and data validation
- **Tableau:** Interactive dashboards and data visualization

## Research Questions

1. How has the Mets' winning percentage evolved since 1962?
2. Which decades have been the most competitively successful?
3. How has fan attendance responded to changes in the Mets' competitive performance throughout franchise history?
4. How has the Mets' competitive performance evolved alongside MLB's adoption of sabermetrics (advanced baseball analytics)?
5. How can traditional and advanced performance metrics help identify the Mets' most impactful players based on their career contributions and peak-season performances with the franchise?
6. Has increased payroll expenditure translated into improved competitive performance for the New York Mets?
7. How have changes in player compensation corresponded with changes in player workload and performance throughout their Mets careers?

## Methodology

The investigation followed a structured analytical workflow:

1. **Data Acquisition:** Collected historical franchise, player performance, attendance, payroll, injury, and economic data from multiple sources. Used Python to retrieve historical injury records through web scraping.
2. **Data Cleaning & Transformation:** Used PostgreSQL to standardize records, identify duplicates, investigate missing values, reconcile player identities, and prepare datasets for analysis.
3. **Data Validation:** Performed record-count checks, cross-dataset comparisons, and missing-value assessments to evaluate data completeness and consistency.
4. **Exploratory Data Analysis:** Examined historical trends, statistical relationships, player contributions, and financial efficiency using aggregations, comparative analysis, and correlation analysis.
5. **Financial Normalization:** Adjusted historical financial figures for inflation using 2025 as the base year and conducted sensitivity analysis to assess the impact of shortened seasons.
6. **Data Visualization:** Developed eight interactive Tableau dashboards to communicate findings and enable users to explore historical trends and player-level performance.
7. **Research Documentation:** Recorded analytical findings, validation results, methodological decisions, and data limitations throughout the investigation.

## Key Findings

- **Competitive Performance:** Historical winning percentages and championship success did not always align.
- **Fan Engagement:** The relationship between competitive performance and spectator attendance varied across seasons and ballpark eras.
- **Financial Investment:** Increased payroll expenditure did not consistently correspond with improved competitive performance.
- **Financial Efficiency:** Inflation-adjusted analysis revealed substantial changes in the cost of winning across decades.
- **Historical Data Integrity:** Gaps in historical injury documentation limited the interpretation of player performance.

Explore the interactive Tableau dashboards for detailed findings, historical comparisons, and player-level analysis.

## Technical Challenges & Solutions

| Technical Challenge | Solution Implemented |
| --- | --- |
| Inconsistent player identities | Cross-referenced player IDs, names, and seasons across datasets. |
| Missing positional classifications | Investigated missing positions using complementary datasets while retaining unresolved classifications. |
| Incomplete financial records | Preserved missing values and restricted financial comparisons to periods with available data. |
| Inflation across decades | Adjusted historical financial figures using the Consumer Price Index (CPI), with 2025 as the base year. |
| Shortened seasons | Conducted sensitivity analysis to evaluate their impact on financial and competitive relationships. |
| Incomplete historical injury records | Accounted for inconsistencies in historical injury reporting without assuming that missing records indicated an absence of injuries. |

## Repository Structure

- `README.md` — Project overview, methodology, findings, and source attribution.
- `sql/01_financial_efficiency.sql` — Inflation-adjusted financial analysis and historical cost-of-winning comparisons.
- `sql/02_injury_data_validation.sql` — Historical injury data cleaning, reconciliation, and validation.

Third-party datasets are not redistributed in this repository.

## Data Limitations

- Historical payroll records prior to 1985 were unavailable within the collected datasets.
- Inflation-adjusted financial comparisons are limited to 1985–2025 due to CPI availability.
- Pandemic-related attendance restrictions affect historical attendance comparisons.
- Some historical player records contain unresolved positional classifications.
- Incomplete injury documentation prevents records without matched injury transactions from being classified as injury-free.
- Statistical relationships do not establish causation.

## Data Sources

The following resources supported the data acquisition, historical research, and validation processes throughout this investigation.

| Data Source | Data Utilized |
| --- | --- |
| [Baseball Reference](https://www.baseball-reference.com/) | Historical attendance, estimated franchise payroll, player statistics, and advanced performance metrics. |
| [MLB Stats API](https://statsapi.mlb.com/) | Historical player hitting statistics. |
| [Major League Baseball (MLB)](https://www.mlb.com/) | Competitive history, postseason records, and official announcements. |
| [The Baseball Cube](https://thebaseballcube.com/) | Opening Day payroll benchmarks. |
| [Retrosheet](https://www.retrosheet.org/) | Historical game-level attendance verification. |
| [Pro Sports Transactions](https://www.prosportstransactions.com/) | Historical injury transactions. |
| [U.S. Bureau of Labor Statistics (BLS)](https://www.bls.gov/cpi/) | Historical Consumer Price Index (CPI-U) for inflation adjustments. |

## Attribution & Disclaimer

Acknowledgment is extended to the organizations and resources listed above for making historical data and research materials accessible.

Third-party datasets are not redistributed in this repository.

This independent analytical project was developed for educational and professional portfolio purposes. It is not affiliated with, endorsed by, or sponsored by the New York Mets or Major League Baseball.
