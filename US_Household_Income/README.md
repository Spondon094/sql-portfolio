# US Household Income: Data Cleaning and EDA in MySQL

**Status:** initial version. Known issues are listed below and will be addressed in later updates.

## Goal
Clean US household income data and explore how land area and income differ across states and place types.

## Data
- Source: [ADD SOURCE AND LINK]
- Household table: 32,533 raw rows
- Statistics table: 32,526 raw rows, with mean and median income
- The two tables are joined on `id`

The dataset is not included in this repository. Download it from the source above.

## Data cleaning
- Renamed the wrongly encoded `id` column in the statistics table
- Removed 7 duplicate rows from the household table (`ROW_NUMBER`)
- Corrected state name spelling and capitalisation (`georia`, `alabama`)
- Filled a blank `Place` value
- Merged the type `Boroughs` into `Borough`
- Checked for zero or missing land area

## Findings
Income results exclude rows where mean income is 0.

| Question | Result |
|---|---|
| Largest states by land area | Alaska, Texas, Oregon |
| Highest average of mean income | District of Columbia 90,668, Connecticut 89,733, New Jersey 89,565 |
| Highest average of median income | New Jersey 126,973, Connecticut 121,240, Massachusetts 119,074 |
| Highest average median by type (more than 100 rows) | CDP 116,377, Track 86,746, Borough 73,384 |

State and type values are unweighted averages across rows, not household-level figures. Median results are affected by the 300,000 values described below.

## Known issues and next steps
- 4,287 statistics rows have a median of exactly 300,000, which may be a cap or placeholder. Excluding them changes the median ranking.
- Most Alabama rows are assigned to Autauga County, including cities such as Birmingham and Mobile. The filled `Place` value relies on this county column.
- The type `CPD` is not yet merged into `CDP`.
- The city-level query does not group by `Type`, does not filter zero incomes and includes cities with a single row. No findings are reported from it.
- Queries for the lowest-ranked states are still to be added.

## Running the script
- Import both tables into a schema named `us_project` and set it as the default schema.
- The column rename is needed only if the `id` column was imported with the encoding characters.
- The script turns safe update mode off and does not turn it back on.
- With `ONLY_FULL_GROUP_BY` enabled, the city-level query can fail with error 1055.

## Files
- [`sql/us_household_income.sql`](sql/us_household_income.sql): cleaning and EDA

## Tools
MySQL, MySQL Workbench

## Credit
[ADD COURSE OR TUTORIAL NAME AND LINK, AND WHAT YOU CHANGED YOURSELF]
