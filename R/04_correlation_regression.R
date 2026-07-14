# ──────────────────────────────────────────────────────────────
# 04_correlation_regression.R
# Pearson correlation, multiple regression, hypothesis testing
# ──────────────────────────────────────────────────────────────

if (!exists("df")) source("R/01_data_preparation.R")

cat("\n── Correlation & Regression Analysis ──────────────────\n")

# ═══════════════════════════════════════════════════════════════
# Pearson correlation
# ═══════════════════════════════════════════════════════════════

cor_vars  <- c("TF_mean", "TS_mean", "LF_mean", "PS_mean")
cor_names <- c("Transformational", "Transactional", "Laissez-faire", "Project Success")

cor_result <- psych::corr.test(df[, cor_vars], method = "pearson")
cor_matrix <- cor_result$r
p_matrix   <- cor_result$p

rownames(cor_matrix) <- cor_names
colnames(cor_matrix) <- cor_names
rownames(p_matrix)   <- cor_names
colnames(p_matrix)   <- cor_names

cat("\nCorrelation matrix:\n")
print(round(cor_matrix, 3))
cat("\nP-values:\n")
print(round(p_matrix, 3))

# Prepare for ggplot heatmap
cor_long <- as.data.frame(as.table(cor_matrix)) %>%
  rename(var1 = Var1, var2 = Var2, r = Freq)
p_long <- as.data.frame(as.table(p_matrix)) %>%
  rename(var1 = Var1, var2 = Var2, p = Freq)

cor_plot_data <- left_join(cor_long, p_long, by = c("var1", "var2")) %>%
  mutate(
    sig_star = case_when(p < 0.001 ~ "***", p < 0.01 ~ "**",
                         p < 0.05 ~ "*", TRUE ~ ""),
    is_diag  = var1 == var2,
    label    = ifelse(is_diag, "", sprintf("%.3f%s", r, sig_star)),
    r_fill   = ifelse(is_diag, NA_real_, r),
    text_col = ifelse(abs(r) > 0.35 & !is_diag, "white", pal$text),
    var1 = factor(var1, levels = cor_names),
    var2 = factor(var2, levels = rev(cor_names))
  )

# ── Figure 6: Correlation matrix ─────────────────────────────

fig_cor <- ggplot(cor_plot_data, aes(x = var1, y = var2, fill = r_fill)) +
  geom_tile(colour = "white", linewidth = 1.5) +
  geom_text(aes(label = label, colour = text_col),
            size = 4.5, fontface = "bold", show.legend = FALSE) +
  scale_fill_gradient2(
    low = "#D73027", mid = "#FFFFFF", high = "#2171B5",
    midpoint = 0, limits = c(-0.5, 1),
    name = "Pearson r",
    breaks = seq(-0.5, 1, 0.25),
    na.value = "#E8E8E8"
  ) +
  scale_colour_identity() +
  labs(
    title    = "Both transformational and transactional styles\ncorrelate strongly with project success",
    subtitle = "Pearson correlation coefficients | ** p < 0.01, *** p < 0.001",
    x = NULL, y = NULL
  ) +
  coord_fixed() +
  theme(
    panel.grid       = element_blank(),
    axis.text.x      = element_text(angle = 25, hjust = 1, size = 11),
    axis.text.y      = element_text(size = 11),
    legend.position  = "right",
    legend.key.height = unit(1.5, "cm")
  )

save_fig(fig_cor, "fig_06_correlation_matrix.png", width = 10, height = 7.5)

# ═══════════════════════════════════════════════════════════════
# Multiple linear regression
# ═══════════════════════════════════════════════════════════════

model <- lm(PS_mean ~ TF_mean + TS_mean + LF_mean, data = df)
model_summary <- summary(model)

cat("\nRegression model summary:\n")
cat(sprintf("  R = %.3f, R-squared = %.3f, Adj. R-squared = %.3f\n",
            sqrt(model_summary$r.squared),
            model_summary$r.squared,
            model_summary$adj.r.squared))
cat(sprintf("  F(%d, %d) = %.3f, p = %.4f\n",
            model_summary$fstatistic[2], model_summary$fstatistic[3],
            model_summary$fstatistic[1],
            pf(model_summary$fstatistic[1],
               model_summary$fstatistic[2],
               model_summary$fstatistic[3],
               lower.tail = FALSE)))

cat("\nCoefficients:\n")
print(round(model_summary$coefficients, 4))

# Standardised coefficients
sx <- apply(df[, c("TF_mean", "TS_mean", "LF_mean")], 2, sd)
sy <- sd(df$PS_mean)
std_betas <- coef(model)[-1] * sx / sy

# Confidence intervals
ci <- confint(model)[-1, ]
ci_std <- ci * sx / sy

coef_data <- data.frame(
  predictor = c("Transformational", "Transactional", "Laissez-faire"),
  b         = coef(model)[-1],
  se        = model_summary$coefficients[-1, "Std. Error"],
  beta      = as.numeric(std_betas),
  t_val     = model_summary$coefficients[-1, "t value"],
  p_val     = model_summary$coefficients[-1, "Pr(>|t|)"],
  ci_low    = as.numeric(ci_std[, 1]),
  ci_high   = as.numeric(ci_std[, 2]),
  stringsAsFactors = FALSE
) %>%
  mutate(
    significant = p_val < 0.05,
    predictor   = factor(predictor,
                         levels = c("Laissez-faire", "Transactional",
                                    "Transformational")),
    p_label = case_when(
      p_val < 0.001 ~ "p < 0.001",
      p_val < 0.01  ~ sprintf("p = %.3f", p_val),
      p_val < 0.05  ~ sprintf("p = %.3f", p_val),
      TRUE          ~ sprintf("p = %.3f", p_val)
    ),
    hypothesis = c("H1: Accepted", "H2: Accepted", "H3: Not Accepted"),
    fill_col   = ifelse(significant, pal$accept, pal$reject)
  )

cat("\nStandardised coefficients:\n")
print(coef_data[, c("predictor", "beta", "ci_low", "ci_high", "t_val", "p_val")])

# ── Figure 7: Regression coefficients ────────────────────────

fig_reg <- ggplot(coef_data,
                  aes(x = beta, y = predictor, colour = significant)) +
  geom_vline(xintercept = 0, colour = "#D0D0D0", linewidth = 0.4,
             linetype = "longdash") +
  geom_segment(aes(x = ci_low, xend = ci_high, yend = predictor),
               linewidth = 1.5, alpha = 0.4) +
  geom_point(size = 5) +
  geom_text(aes(label = sprintf("β = %.3f  (%s)", beta, p_label)),
            hjust = -0.1, vjust = -1.2, size = 3.8, show.legend = FALSE) +
  geom_label(aes(label = hypothesis, x = ci_high + 0.32),
             size = 3.2, fontface = "bold",
             fill = "white", linewidth = 0.3, show.legend = FALSE) +
  scale_colour_manual(
    values = c("TRUE" = pal$accept, "FALSE" = pal$reject),
    guide  = "none"
  ) +
  scale_x_continuous(limits = c(-0.35, 1.0)) +
  labs(
    title    = "Transformational and transactional styles predict project success",
    subtitle = sprintf(
      "Standardised regression coefficients with 95%% CI | R² = %.3f, F(3, 87) = %.2f, p < 0.001",
      model_summary$r.squared, model_summary$fstatistic[1]
    ),
    x = "Standardised coefficient (β)",
    y = NULL
  ) +
  theme(panel.grid.major.y = element_blank())

save_fig(fig_reg, "fig_07_regression.png", width = 11, height = 4.5)

cat("[correlation & regression] Figures saved.\n")
