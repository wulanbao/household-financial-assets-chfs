# Key Factors Influencing Household Financial Assets in China

Individual project for ECON 503 (Econometrics), University of Illinois Urbana-Champaign, Spring 2026.

## Question

Which household characteristics explain how much a household holds in financial assets? I look at wage income, age, education, urban residence, and the share of spending that goes to basic consumption.

## Data

- **Source:** 2019 China Household Finance Survey (CHFS), Southwestern University of Finance and Economics.
- **Sample:** household and individual files merged on household and person IDs; adults 18+ with complete data. **57,016 observations.**
- The raw data are not included here, because the CHFS user agreement does not allow redistribution. Researchers can apply for access through the CHFS data center.

## Method

I built the model step by step and kept a change only if it improved fit without hurting stability:

| Step | Specification | R² |
|---|---|---|
| 1 | Baseline OLS in levels | 0.163 |
| 2 | Log–log model (income and assets in logs) | 0.164 |
| 3 | + quadratic terms for log income and age | 0.179 |
| 4 | + cubic terms (dropped: tiny gain, VIFs above 1,000) | 0.179 |
| 5 | + urban and college-degree dummies | 0.229 |
| 6 | + education interactions (only education × income kept) | 0.230 |
| 7 | **Final model**, with heteroskedasticity-robust SEs | 0.230 |

At each step I checked multicollinearity (VIF), functional form (Ramsey RESET), and joint significance (F-tests). In the final model, Breusch–Pagan and White tests reject constant variance, so I report robust standard errors.

## Main findings

- Higher income, a college degree, and urban residence are all linked to larger financial assets.
- A larger share of basic consumption is linked to smaller financial assets.
- Age has an inverted-U relationship with financial assets, consistent with life-cycle theory.
- The income effect differs by education group.
- Results stay significant with robust standard errors.

## Files

| Path | What it is |
|---|---|
| `code/chfs_financial_assets.do` | Stata code: merge, variable construction, all regressions and tests |
| `figures/` | Distributions of log financial assets and log wage income |
| `report/household_financial_assets_report.pdf` | Full write-up |

## How to run

1. Request the CHFS 2019 household (`chfs2019_master_202112.dta`) and individual (`chfs2019_ind_202112.dta`) files.
2. Put them in a `data/` folder next to `code/`.
3. Run `code/chfs_financial_assets.do` in Stata.

**Tools:** Stata
