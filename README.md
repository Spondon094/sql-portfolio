# SQL Portfolio

SQL projects by Spondon, covering data cleaning and exploratory data analysis (EDA) in MySQL.

## Projects

| No. | Project | Tools | Topics |
|---|---|---|---|
| 01 | [World Life Expectancy](01-world-life-expectancy/) | MySQL | Data cleaning, EDA |
| 02 | [US Household Income](02-us-household-income/) | MySQL | Data cleaning, joins, EDA |

### 01. World Life Expectancy
Cleans a country-level health dataset and compares life expectancy over time, by GDP and by development status.

- Removes duplicate rows and fills blank status and life expectancy values
- Compares yearly averages, ranges within countries, and GDP and status groups

### 02. US Household Income (initial version)
Cleans US household income data and compares land area and income across states and place types.

- Removes duplicate rows and fixes inconsistent state and type names
- Joins the household and statistics tables to rank states and place types

Known issues are listed in the project README.

## SQL techniques used

| Technique | Projects |
|---|---|
| Duplicate removal with `ROW_NUMBER()` | 01, 02 |
| Aggregation with `GROUP BY` and `HAVING` | 01, 02 |
| Filling missing values with self-joins | 01 |
| Conditional aggregation with `CASE` | 01 |
| Rolling totals with `SUM() OVER` | 01 |
| Combining tables with `INNER JOIN` | 02 |

## Repository structure
Each project folder contains:

- `README.md`: goal, data, cleaning steps and findings, with limitations or known issues
- `sql/`: the MySQL script

Datasets are not included in this repository.

## Tools
MySQL, MySQL Workbench
