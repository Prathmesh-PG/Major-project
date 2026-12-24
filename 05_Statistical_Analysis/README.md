# Statistical Analysis

## Project Overview

This stage of the Black Friday Sales Analysis project applies statistical testing to evaluate whether selected differences in customer purchasing behaviour are statistically significant.

The analysis focuses on gender, city category, age group and marital status to validate the business hypotheses developed during the business understanding stage.

## Objectives

- Test the four defined business hypotheses.
- Apply appropriate statistical tests to compare customer groups.
- Evaluate statistical significance using p-values.
- Calculate confidence intervals as part of the statistical analysis.
- Interpret the findings in the context of customer purchasing behaviour.
- Identify findings that can support business recommendations.

## Business Hypotheses and Statistical Tests

| Hypothesis | Comparison | Statistical Test |
|---|---|---|
| H1 | Difference in Average Purchase between male and female customers | Welch's Independent Samples t-test |
| H2 | Difference in Purchase Count across City Categories | One-way ANOVA |
| H3 | Difference in Total Spend across Age Groups | One-way ANOVA |
| H4 | Difference in Purchase Count between married and unmarried female customers | Welch's Independent Samples t-test |

## Statistical Test Results

### H1 — Gender and Average Purchase

- **Test:** Welch's Independent Samples t-test
- **Result:** Statistically significant
- **P-value:** 8.50 × 10⁻⁵⁹

The analysis identified a statistically significant difference in Average Purchase between male and female customers.

### H2 — City Category and Purchase Count

- **Test:** One-way ANOVA
- **Result:** Statistically significant
- **P-value:** 9.92 × 10⁻²⁰⁹

The analysis identified statistically significant differences in Purchase Count across the city categories.

### H3 — Age Group and Total Spend

- **Test:** One-way ANOVA
- **Result:** Statistically significant
- **P-value:** 2.43 × 10⁻²⁰

The analysis identified statistically significant differences in Total Spend across age groups.

### H4 — Marital Status and Purchase Count among Female Customers

- **Test:** Welch's Independent Samples t-test
- **Result:** Not statistically significant
- **P-value:** 0.3976

The analysis did not find sufficient statistical evidence of a difference in Purchase Count between married and unmarried female customers.

## Key Findings

- Average Purchase differs significantly between male and female customers.
- Purchase Count differs significantly across City Categories.
- Total Spend differs significantly across age groups.
- No statistically significant difference in Purchase Count was identified between married and unmarried female customers.

## Tools and Technologies

- Python
- Pandas
- NumPy
- SciPy
- Jupyter Notebook

## Project Files

- `Statistical_Tests.ipynb` — Jupyter Notebook containing the statistical analysis, hypothesis testing and results.
- `Statistical_Tests.html` — HTML export of the notebook for convenient viewing.

## Conclusion

The statistical analysis provides evidence of differences in purchasing behaviour across selected customer demographics and geographic segments. Three of the four hypotheses showed statistically significant results, while the marital-status comparison among female customers was not statistically significant.

These findings contribute to the project's overall business insights and recommendations.

