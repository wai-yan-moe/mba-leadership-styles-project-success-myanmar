# Codebook

This document maps each survey item code to its full questionnaire text, grouped by construct and dimension. All items were measured on a 5-point Likert scale: 1 (Strongly Disagree), 2 (Disagree), 3 (Neutral), 4 (Agree), 5 (Strongly Agree).

## Section A: Respondent Profile

| Variable | Question |
|----------|----------|
| Gender | What is your gender? |
| Age | What is your age group? |
| Education | What is your highest academic qualification? |
| Experience | How many working experiences do you have? |
| Job Level | What is your job level? |

## Section B: Leadership Styles

The leadership styles questionnaire was **adopted** from Imam, T., Tyasari, I. & Pahi, M.H. (2017).

### Transformational Leadership Style (TF1-TF16)

#### Idealised Influence (TF1-TF5, TF10)

| Code | Statement |
|------|-----------|
| TF1 | My leader/manager instils pride in me for being associated with her/him |
| TF2 | My leader/manager goes beyond self-interest for the good of staff |
| TF3 | My leader/manager has my respect |
| TF4 | My leader/manager emphasizes on the specific importance of having a strong sense of purpose |
| TF5 | My leader/manager considers moral & ethical consequences of his/her decisions |
| TF10 | My leader/manager takes notice of whether or not he/she is appreciated by his/her staff |

#### Inspirational Motivation (TF6-TF9)

| Code | Statement |
|------|-----------|
| TF6 | My leader/manager emphasizes on the importance of group missions |
| TF7 | My leader/manager talks optimistically about the future |
| TF8 | My leader/manager articulates a compelling vision for the company |
| TF9 | My leader/manager expresses confidence on goal achievement |

#### Intellectual Stimulation (TF11-TF12)

| Code | Statement |
|------|-----------|
| TF11 | My leader/manager considers deferent perspectives when solving problems |
| TF12 | My leader/manager suggests new ways to accomplish my work |

#### Individualised Consideration (TF13-TF16)

| Code | Statement |
|------|-----------|
| TF13 | My leader/manager spends time on training and coaching |
| TF14 | My leader/manager treats me as an individual rather than as member of a group |
| TF15 | My leader/manager considers me as having different needs/abilities/aspiration |
| TF16 | My leader/manager helps me to develop my professional strengths |

### Transactional Leadership Style (TS1-TS10)

#### Contingent Reward (TS1-TS3)

| Code | Statement |
|------|-----------|
| TS1 | My leader/manager provides with assistants an exchange for my effort |
| TS2 | My leader/manager discusses with specific terms who is responsible for achieving performance targets |
| TS3 | My leader/manager expresses satisfaction when meeting performance |

#### Management by Exception - Active (TS4-TS7)

| Code | Statement |
|------|-----------|
| TS4 | My leader/manager focuses attention on irregularities/mistake deviation from standards |
| TS5 | My leader/manager gives all attention in dealing with mistake/complains/failure |
| TS6 | My leader/manager keeps track of all mistakes |
| TS7 | My leader/manager directs my attention towards failures to meet standards |

#### Management by Exception - Passive (TS8-TS10)

| Code | Statement |
|------|-----------|
| TS8 | My leader/manager waits for things go to wrong before taking action |
| TS9 | My leader/manager believes in not making changes unless necessary |
| TS10 | My leader/manager takes action only when problem become serious |

### Laissez-Faire Leadership Style (LF1-LF3)

| Code | Statement |
|------|-----------|
| LF1 | My leader/manager is absent when needed |
| LF2 | My leader/manager avoids making decisions |
| LF3 | My leader/manager delays responding to urgent questions |

## Section C: Project Success

The project success questionnaire was **adapted** from Kadir, A. (2020).

| Code | Statement |
|------|-----------|
| PS1 | The project was completed on time |
| PS2 | The project was completed within budget |
| PS3 | The project had only minor changes |
| PS4 | Project was managed in a coordinated way |
| PS5 | The donors and partner organisations were kept informed of the project's progress |
| PS6 | The project met the donors' requirements |
| PS7 | The donors and beneficiaries were satisfied |
| PS8 | Donors and partner organisations are willing to work together with your organisations in the future |

## Composite Scores

The R scripts compute the following composite variables as row-wise means:

| Variable | Items | Description |
|----------|-------|-------------|
| TF_mean | TF1-TF16 | Overall transformational leadership |
| TS_mean | TS1-TS10 | Overall transactional leadership |
| LF_mean | LF1-LF3 | Overall laissez-faire leadership |
| PS_mean | PS1-PS8 | Overall project success |
| TF_idealised | TF1-TF5, TF10 | Idealised influence dimension |
| TF_inspirational | TF6-TF9 | Inspirational motivation dimension |
| TF_intellectual | TF11-TF12 | Intellectual stimulation dimension |
| TF_individual | TF13-TF16 | Individualised consideration dimension |
| TS_contingent | TS1-TS3 | Contingent reward dimension |
| TS_active | TS4-TS7 | Management by exception (active) dimension |
| TS_passive | TS8-TS10 | Management by exception (passive) dimension |

## Sources

- Imam, T., Tyasari, I. & Pahi, M.H. (2017). Re-evaluating Multifactor Leadership Questionnaire Construct: A Validation Study in the Pharmaceutical Sector of Punjab, Pakistan Context. *Jurnal Ekonomi Modernisasi*, 13(3), 131-144. https://doi.org/10.21067/jem.v13i3.2160

- Kadir, A. (2020). *The Influence of Leadership Style on Mega Project Success in Malaysia: A Case Study of KVMRT Sungai Buloh-Kajang Project Management*. Universiti Tun Abdul Razak (UNIRAZAK).
