# A Study on The Influence of Leadership Styles on Project Success for Civil Society Organisations in Rakhine State, Myanmar

![R](https://img.shields.io/badge/R-4.5.1-276DC3?logo=r&logoColor=white)
![Status](https://img.shields.io/badge/status-complete-brightgreen)
![Licence](https://img.shields.io/badge/licence-MIT-blue)

This repository contains the R scripts and visualisations for a cross-sectional quantitative study investigating how three leadership styles influence project success in civil society organisations (CSOs) operating in Rakhine State, Myanmar. The study was originally completed in September 2022 as a research project for the International Executive Master of Business Administration in Strategic & Project Management (MBA) at Ecole Superieure de Gestion et Commerce International (ESGCI), in collaboration with Mantissa College, Malaysia. The original analysis was conducted in SPSS and Microsoft Excel; this repository reproduces and visualises the results in R.

## Background

Since the 2021 military takeover, CSOs reported they were forced to make significant changes to their processes as a result of security concerns, weakening domestic currency, and humanitarian crises. CSOs have been trying to fill some of the gaps in health and socioeconomic needs. Most of them have project-based funding, and due to the situation, they are operating with a limited budget, time and scope. Therefore, tackling this problem calls for effective leadership and project management.

On the subject of leadership, there are several published studies conducted in Myanmar. However, most of them focus on leadership approaches other than the relationship between leadership styles and project success. The purpose of this study is to investigate the influence of three different leadership styles -- transformational, transactional and laissez-faire -- with their dimensions towards the project success for CSOs in Rakhine State, Myanmar. This study bridged the gap between leadership styles and project success and identified starting points for the future direction of leadership and project management research in Myanmar.

## Research Design

This study followed a cross-sectional quantitative approach utilising both descriptive and explanatory research. A stratified sampling method (non-managerial and managerial) was used to collect the sample from the target population of CSOs' employees from Rakhine State, Myanmar. The questionnaire was designed using a 5-point Likert scale, with questions on leadership styles adopted from Imam et al. (2017) and project success adapted from Kadir (2020). The time frame for data collection was between 19th October 2022 and 30th October 2022. A 91% survey response rate was achieved from a sample size of 100, resulting in 91 valid responses.

Due to the ongoing country-wide armed conflict, the researcher was unable to collect the names of respondents or the organisation names, as CSOs were delivering frontline humanitarian relief in conflict areas. An anonymous survey that does not collect personally identifiable information was used to protect recipients and the CSOs involved in this study.

Three hypotheses were tested using Pearson's correlation and multiple linear regression analysis:

- **H1:** Transformational leadership style has a positive effect on project success
- **H2:** Transactional leadership style has a positive effect on project success
- **H3:** Laissez-faire leadership style has a positive effect on project success

## Key Findings

### Respondent Profile

The female respondents (52.7%) were slightly more than male respondents (45.1%), with the rest (2.2%) being other. The majority of respondents were between 18 and 25 years old (45.1%), and 67% held a Bachelor's degree. In terms of working experience, the largest group had 1 to 3 years (29.7%), followed by 4 to 6 years (28.6%). Non-managerial positions accounted for 85.7% of respondents.

![Respondent Profile](figures/fig_01_demographics.png)

### Reliability

All scales demonstrated acceptable internal consistency. Cronbach's alpha values were 0.945 for transformational leadership (16 items), 0.694 for transactional leadership (10 items), 0.722 for laissez-faire leadership (3 items) and 0.874 for project success (8 items).

![Reliability](figures/fig_02_reliability.png)

### Level of Agreement

Among the three leadership styles, transformational had the highest mean value of 3.97, followed by transactional with 3.67 and laissez-faire with the lowest value of 2.79. All 91 respondents agreed with both transformational and transactional leadership styles while they did not agree with laissez-faire leadership styles used in their civil society organisations during projects. The overall project success variable had a mean value of 4.12.

As for the dimensions of transformational leadership, inspirational motivation was the most agreed among respondents (M = 4.08) while individualised consideration was the least agreed (M = 3.85). As for transactional leadership, management by exception (active) was the most agreed (M = 3.87) and management by exception (passive) was the least agreed (M = 3.36).

![Construct Comparison](figures/fig_04_construct_comparison.png)

![Item Means](figures/fig_03_item_means.png)

![Dimension Means](figures/fig_05_dimension_means.png)

### Correlation

The correlation coefficient between transformational leadership style and project success was 0.618 (p < 0.001), indicating a strong positive correlation. The correlation coefficient between transactional leadership style and project success was 0.548 (p < 0.001), indicating a moderate positive correlation. The correlation coefficient between laissez-faire leadership style and project success was -0.018 (p = 0.864). There was no statistically significant relationship between laissez-faire leadership style and project success.

![Correlation Matrix](figures/fig_06_correlation_matrix.png)

### Regression and Hypothesis Testing

The multiple correlation coefficient between different leadership styles and project success was 0.666, indicating a strong positive relationship. The R-squared value of 0.443 revealed that 44% of the variation in project success was explained by the three leadership styles. The F-test (F(3, 87) = 23.072, p < 0.001) confirmed that the model was a good fit for the data.

The standardised regression coefficients showed that transformational leadership (Beta = 0.441, p < 0.001) and transactional leadership (Beta = 0.309, p = 0.003) were significant positive predictors of project success. Laissez-faire leadership (Beta = -0.064, p = 0.438) was not a significant predictor. Therefore, **H1 was accepted**, **H2 was accepted** and **H3 was not accepted**.

![Regression Coefficients](figures/fig_07_regression.png)

## Conclusions and Implications

The overall research objectives were achieved as this study was able to determine which leadership styles influence project success in CSOs in Rakhine State, Myanmar. According to the research findings, the transformational leadership style had the highest influence on the success of the project in CSOs. The transactional leadership style also positively affected project success in CSOs. However, as for the laissez-faire leadership style, there was no impact on project success.

This study found statistically significant relationships between key variables that could enable project practitioners to analyse a certain variable in further detail. The findings can also support CSOs in managing their projects successfully during challenging times. The results can be used as a strategic tool for creating or improving an organisational culture based on the variables studied. Managers, leaders and project practitioners can adjust or adopt leadership styles in order to manage their projects successfully.

According to the analysis, the transformational leadership style was proven to be the most effective for project success. The agreement levels showed that inspirational motivation was the most agreed dimension among respondents, while individualised consideration was the least agreed. This suggested that for managers and leaders, the focus should be placed on recognising the particular skills that each employee brings to the workplace and assisting them in acquiring and demonstrating these skills and behaviours.

## Limitations

This study had inherent limitations due to time and resource constraints as well as the political landscape for the chosen industry. This study was not able to include every CSO employee as the chosen sample size was small. Due to the limited scope, a more in-depth study or larger sample size could be utilised in future studies for either Rakhine State or other parts of Myanmar. It was also found that 44% of the variation in project success was explained by leadership styles. Therefore, future research could focus on other factors that could also influence project success.

The raw survey data and the full research report are not included in this repository. As the data were collected from CSO employees operating in conflict areas in Rakhine State, sharing identifiable or traceable data could pose security risks to respondents and the organisations involved. This decision was made to protect the safety and confidentiality of all participants.

## Repository Structure

```
.
├── R/
│   ├── 00_setup.R                    # Packages, colour palette, SWD theme
│   ├── 01_data_preparation.R         # Data import, cleaning, composite scores
│   ├── 02_descriptive_analysis.R     # Demographics, item means, constructs
│   ├── 03_reliability_analysis.R     # Cronbach's alpha
│   ├── 04_correlation_regression.R   # Pearson correlation, multiple regression
│   └── run_all.R                     # Run the full analysis pipeline
├── figures/                          # All generated figures (PNG)
├── CODEBOOK.md                       # Survey item mapping and sources
├── REFERENCES.md                     # Academic references
├── DECLARATION.md                    # Academic declarations
├── LICENSE                           # MIT licence (code only)
└── README.md
```

## Visualisation Style

The figures in this repository follow a storytelling-with-data (SWD) aesthetic influenced by [empathy87/storytelling-with-data](https://github.com/empathy87/storytelling-with-data). The R scripts use a custom `theme_swd()` function built on `ggplot2` with a consistent colour palette, minimal gridlines and narrative-focused titles. The theme and colour definitions are in [`R/00_setup.R`](R/00_setup.R) and can be adapted for other research projects.

## Citation

If you wish to reference this work:

> Moe, W.Y. (2022). *A Study on The Influence of Leadership Styles on Project Success for Civil Society Organisations in Rakhine State, Myanmar*. International Executive Master of Business Administration in Strategic & Project Management, Ecole Superieure de Gestion et Commerce International (ESGCI), in collaboration with Mantissa College, Malaysia.

## Licence

The R scripts in this repository are released under the [MIT Licence](LICENSE). The research content, findings and intellectual property remain the work of the author.

The survey instrument for leadership styles was adopted from Imam et al. (2017) and the project success instrument was adapted from Kadir (2020). The full references are provided below for convenience:

> Imam, T., Tyasari, I. & Pahi, M.H. (2017). Re-evaluating Multifactor Leadership Questionnaire Construct: A Validation Study in the Pharmaceutical Sector of Punjab, Pakistan Context. *Jurnal Ekonomi Modernisasi*, 13(3), 131-144. https://doi.org/10.21067/jem.v13i3.2160

> Kadir, A. (2020). *The Influence of Leadership Style on Mega Project Success in Malaysia: A Case Study of KVMRT Sungai Buloh-Kajang Project Management*. Universiti Tun Abdul Razak (UNIRAZAK).
