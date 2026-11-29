# World Life Expectancy: Data Cleaning and EDA in MySQL

## Goal
Clean a country-level health dataset and explore how life expectancy changed over time and how it differs by GDP and development status.

## Data
- Source: [ADD SOURCE AND LINK]
- Raw file: 2,941 rows, 193 countries, years labelled 2007 to 2022
- Columns used include Country, Year, Status, Life expectancy, Adult Mortality, GDP and BMI

## Data cleaning
- Removed 3 duplicate Country and Year rows (`ROW_NUMBER`)
- Filled 8 blank `Status` values from other rows of the same country (self-join)
- Filled 2 blank life expectancy values with the average of the previous and following year

## Findings
Zero values are treated as missing in the yearly, status and GDP threshold results.

| Question | Result |
|---|---|
| Average life expectancy by country row, 2007 vs 2022 | 66.75 vs 71.62 years |
| Developed (32 countries) vs Developing (151) | 79.2 vs 67.1 years |
| GDP at least 1500 vs below 1500 | 74.4 vs 63.7 years |
| Largest ranges within a country | Haiti 28.7, Zimbabwe 22.7, Eritrea 21.7 years |

These are descriptive comparisons and do not show cause. Averages are not weighted by population. The GDP threshold of 1500 is a chosen cut-off. Haiti's range is driven largely by a single low value (36.3 in 2017).

## Limitations
- 448 rows have GDP 0 after removing duplicates
- 10 countries have only one row, with life expectancy 0
- Some values look truncated (for example BMI 5.8 beside values near 50)
- The year labels may differ from those in the original source data
- Some status labels look doubtful (for example Canada and France as Developing)

## Files
- [`sql/world_life_expectancy.sql`](sql/world_life_expectancy.sql): cleaning and EDA

## Tools
MySQL, MySQL Workbench

## Credit
[ADD COURSE OR TUTORIAL NAME AND LINK, AND WHAT YOU CHANGED YOURSELF]
