# Video Games & Behavioural Extremity: An Econometric Analysis

An empirical study examining the relationship between video game session duration and behavioural extremity among university students, using primary survey data, statistical hypothesis testing, multiple regression and quadratic modelling.

## Project Overview

This project investigates whether the duration of video game sessions is associated with changes in behavioural tendencies, particularly aggression, emotional responses and social interactions.

Using a self-designed questionnaire and responses from **74 LUMS students**, the study constructs a composite Behaviour Extremity Score and applies econometric techniques to examine the relationship between gaming duration and behavioural outcomes.

A key focus of the analysis is identifying potential nonlinear effects that may be overlooked by conventional linear regression models.

## Research Question

Does the time spent playing video games per session have a statistically significant relationship with behavioural extremity among university students?

**Hypotheses:**
- H₀: Gaming session duration has no statistically significant relationship with behavioural extremity.
- H₁: Gaming session duration has a statistically significant relationship with behavioural extremity.

Significance level: 5%.

## Data Collection & Variable Construction

Primary data was collected through a self-designed survey covering gaming habits, gaming preferences and behavioural tendencies.

The dataset comprises 74 responses, with survey answers converted into numerical scores for statistical analysis.

**Key variables:**

| Variable | Role | Measurement |
|---|---|---|
| Behaviour Extremity Score | Dependent | Composite score out of 52 |
| Gaming Session Duration | Independent | Ordinal score representing session-duration categories |
| Explicitness of Games | Control | Frequency of playing explicit games |
| Gaming Company | Control | Whether respondents play alone or with others |
| Trolling Experience | Control | Reported experience of bullying, threats or trolling |

Additional variables examined included gender, frequency of gaming, years of gaming experience and types of games played.

### Behaviour Extremity Score

The dependent variable was constructed by aggregating responses to 13 behavioural questions covering:
- Decision-making and impulsivity
- Reactions to frustration and losing
- Aggressive responses and emotional expression
- Social interaction and isolation
- Empathy and interpersonal behaviour

Individual responses were assigned scores on a 1–4 scale, with certain non-player responses assigned zero, producing a composite score out of 52.

### Gaming Duration

The independent variable was converted into an ordinal numerical scale:

| Survey response | Score |
|---|---:|
| I don't play | 0 |
| Less than 1 hour | 1 |
| 1–2 hours | 2 |
| 3–4 hours | 3 |
| 5+ hours | 4 |

These scores represent duration categories rather than actual hours.

## Methodology & Statistical Analysis

The analysis was conducted in R and followed a progressive econometric modelling approach.

**1. Exploratory Data Analysis**
- Descriptive statistics and distribution analysis.
- Boxplots and bar charts to examine variable distributions.
- Scatterplots to investigate the relationship between gaming duration and behavioural extremity.

**2. Hypothesis Testing & Correlation**
- One-sample t-test of the mean behavioural extremity score.
- Pearson correlation analysis between gaming duration and behavioural extremity.
- Correlation testing to assess the suitability of potential control variables.
- Independent-samples t-tests to examine gender differences in gaming duration and behavioural scores.

**3. Linear Regression**
- Estimated the baseline relationship between gaming duration and behavioural extremity.
- Introduced potential control variables individually.
- Developed a multiple regression model incorporating explicitness of games, gaming company and trolling experience.

**4. Nonlinear Regression**
- Examined the possibility of a nonlinear relationship using a locally smoothed scatterplot (LOESS).
- Introduced a squared gaming-duration term into the multiple regression model.
- Compared linear and quadratic specifications using a nested-model ANOVA F-test.

## Key Findings

The analysis produced several notable findings:

- **Weak baseline association:** Gaming duration and behavioural extremity exhibited a weak positive correlation (0.13).
- **Limited linear explanatory power:** The baseline linear regression explained approximately 1.6% of the variation in behavioural extremity.
- **Control-variable analysis:** Explicitness of games, gaming company and trolling experience were retained in the controlled regression specification.
- **Evidence of nonlinearity:** Introducing a quadratic gaming-duration term significantly improved model fit compared with the linear specification (ANOVA p-value = 0.0418).
- **Quadratic relationship:** The estimated squared-duration coefficient was positive (0.7984, p = 0.042), while the linear coefficient was negative (-2.8390, p = 0.086).
- **Limited overall explanatory power:** The quadratic model had an adjusted R² of approximately 4.6%.

Overall, the results suggest a potential nonlinear association between gaming session duration and behavioural extremity, with the fitted relationship exhibiting upward curvature at higher duration categories.

## Tools & Technical Skills

- **R:** Statistical programming, data analysis and econometric modelling.
- **Excel:** Survey response processing, numerical scoring and data organisation.
- **Statistical techniques:** Descriptive statistics, hypothesis testing, Pearson correlation, t-tests, multiple linear regression, quadratic regression and ANOVA.
- **Visualisation:** Boxplots, bar charts, scatterplots and LOESS smoothing.

## Repository Contents

- `RScript.R` – R code covering exploratory analysis, hypothesis testing, correlation, regression specifications and quadratic model comparison.
- `Data Dictionary and Summary.xlsx` – Survey questionnaire, variable definitions, response scoring framework, behavioural score calculations and processed dataset.
- `Data.xlsx` – Dataset to be imported through the R script.
- `Summary Presentation` – A cheerful presentation made by our group discussing a summarized view of our project and findings.

## Limitations

The study uses a relatively small sample of 74 university students and relies on self-reported survey responses. The behavioural extremity score is a constructed measure based on questionnaire responses rather than a clinically validated psychological instrument.

Furthermore, the observational research design does not establish causation. The low adjusted R² also indicates that most variation in behavioural extremity remains unexplained by the variables included in the model.

The findings should therefore be interpreted as exploratory evidence of an association rather than proof that gaming duration causes behavioural changes.

---

**Research Focus:** Applied Econometrics | Behavioural Analysis | Nonlinear Regression | Quantitative Research
