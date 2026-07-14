# ──────────────────────────────────────────────────────────────
# 01_data_preparation.R
# Load survey data, clean demographics, compute composite scores
# ──────────────────────────────────────────────────────────────

if (!exists("pal")) source("R/00_setup.R")

raw <- read_csv(
  "_archive/Survey Data.csv",
  locale = locale(encoding = "Windows-1252"),
  show_col_types = FALSE
)

df <- raw %>%
  rename(
    gender     = Gender,
    age        = Age,
    education  = Education,
    experience = `Working Experiences`,
    job_level  = `Job Level`
  )

# ── Clean demographic values ─────────────────────────────────
df <- df %>%
  mutate(
    age = case_when(
      grepl("18", age) ~ "18-25",
      grepl("26", age) ~ "26-35",
      grepl("36", age) ~ "36-45",
      grepl("46", age) ~ "46-55",
      TRUE             ~ age
    ),
    education = case_when(
      grepl("High school", education, ignore.case = TRUE) ~ "High school",
      grepl("Diploma", education, ignore.case = TRUE)     ~ "Diploma",
      grepl("Bachelor", education, ignore.case = TRUE)    ~ "Bachelor's degree",
      grepl("Master", education, ignore.case = TRUE)      ~ "Master's degree",
      grepl("Doctor", education, ignore.case = TRUE)      ~ "Doctorate",
      TRUE                                                 ~ "Other"
    ),
    experience = case_when(
      grepl("Less", experience, ignore.case = TRUE) ~ "<1 year",
      grepl("More", experience, ignore.case = TRUE) ~ ">9 years",
      grepl("7", experience)                         ~ "7-9 years",
      grepl("4", experience)                         ~ "4-6 years",
      TRUE                                           ~ "1-3 years"
    ),
    job_level = ifelse(grepl("Non", job_level), "Non-managerial", "Managerial")
  )

# ── Factor levels for ordinal variables ──────────────────────
df$age <- factor(df$age,
                 levels = c("18-25", "26-35", "36-45", "46-55"))
df$education <- factor(df$education,
                       levels = c("High school", "Diploma", "Bachelor's degree",
                                  "Master's degree", "Other"))
df$experience <- factor(df$experience,
                        levels = c("<1 year", "1-3 years", "4-6 years",
                                   "7-9 years", ">9 years"))

# ── Composite scores ─────────────────────────────────────────
df <- df %>%
  rowwise() %>%
  mutate(
    TF_mean = mean(c_across(TF1:TF16)),
    TS_mean = mean(c_across(TS1:TS10)),
    LF_mean = mean(c_across(LF1:LF3)),
    PS_mean = mean(c_across(PS1:PS8)),

    TF_idealised      = mean(c_across(c(TF1, TF2, TF3, TF4, TF5, TF10))),
    TF_inspirational   = mean(c_across(c(TF6, TF7, TF8, TF9))),
    TF_intellectual    = mean(c_across(c(TF11, TF12))),
    TF_individual      = mean(c_across(c(TF13, TF14, TF15, TF16))),

    TS_contingent = mean(c_across(c(TS1, TS2, TS3))),
    TS_active     = mean(c_across(c(TS4, TS5, TS6, TS7))),
    TS_passive    = mean(c_across(c(TS8, TS9, TS10)))
  ) %>%
  ungroup()

# ── Item labels (abbreviated for figures) ────────────────────
item_labels <- c(
  TF1  = "Instils pride in association",
  TF2  = "Goes beyond self-interest",
  TF3  = "Has my respect",
  TF4  = "Emphasises sense of purpose",
  TF5  = "Considers moral consequences",
  TF6  = "Emphasises group missions",
  TF7  = "Talks optimistically about future",
  TF8  = "Articulates compelling vision",
  TF9  = "Expresses confidence on goals",
  TF10 = "Notices if appreciated",
  TF11 = "Considers different perspectives",
  TF12 = "Suggests new ways to work",
  TF13 = "Spends time on training",
  TF14 = "Treats as individual",
  TF15 = "Considers different needs",
  TF16 = "Helps develop strengths",
  TS1  = "Provides assistance for effort",
  TS2  = "Discusses performance targets",
  TS3  = "Satisfaction on performance",
  TS4  = "Focuses on deviations",
  TS5  = "Attends to mistakes/failures",
  TS6  = "Keeps track of mistakes",
  TS7  = "Directs attention to failures",
  TS8  = "Waits for things to go wrong",
  TS9  = "No changes unless necessary",
  TS10 = "Acts only when problems serious",
  LF1  = "Absent when needed",
  LF2  = "Avoids making decisions",
  LF3  = "Delays urgent responses",
  PS1  = "Completed on time",
  PS2  = "Completed within budget",
  PS3  = "Only minor changes",
  PS4  = "Managed in coordinated way",
  PS5  = "Donors kept informed",
  PS6  = "Met donors' requirements",
  PS7  = "Donors/beneficiaries satisfied",
  PS8  = "Willing to work together in future"
)

cat("[data] Loaded", nrow(df), "respondents,", ncol(df), "variables.\n")
