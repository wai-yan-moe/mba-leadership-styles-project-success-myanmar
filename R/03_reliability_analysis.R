# ──────────────────────────────────────────────────────────────
# 03_reliability_analysis.R
# Cronbach's alpha for each construct
# ──────────────────────────────────────────────────────────────

if (!exists("df")) source("R/01_data_preparation.R")

cat("\n── Reliability Analysis ────────────────────────────────\n")

# check.keys = FALSE to match SPSS output (which does not auto-reverse items)
alpha_tf <- psych::alpha(df[, paste0("TF", 1:16)], check.keys = FALSE)
alpha_ts <- psych::alpha(df[, paste0("TS", 1:10)], check.keys = FALSE)
alpha_lf <- psych::alpha(df[, paste0("LF", 1:3)], check.keys = FALSE)
alpha_ps <- psych::alpha(df[, paste0("PS", 1:8)], check.keys = FALSE)

reliability <- data.frame(
  construct = c("Transformational\n(16 items)",
                "Transactional\n(10 items)",
                "Laissez-faire\n(3 items)",
                "Project Success\n(8 items)"),
  alpha   = c(alpha_tf$total$raw_alpha,
              alpha_ts$total$raw_alpha,
              alpha_lf$total$raw_alpha,
              alpha_ps$total$raw_alpha),
  n_items = c(16, 10, 3, 8),
  stringsAsFactors = FALSE
) %>%
  mutate(
    above_threshold = alpha >= 0.70,
    construct = factor(construct, levels = rev(construct))
  )

cat("\nCronbach's Alpha:\n")
cat(sprintf("  Transformational : %.3f (%d items)\n", reliability$alpha[1], 16))
cat(sprintf("  Transactional    : %.3f (%d items)\n", reliability$alpha[2], 10))
cat(sprintf("  Laissez-faire    : %.3f (%d items)\n", reliability$alpha[3], 3))
cat(sprintf("  Project Success  : %.3f (%d items)\n", reliability$alpha[4], 8))

# ═══════════════════════════════════════════════════════════════
# Figure 2: Reliability
# ═══════════════════════════════════════════════════════════════

fig_reliability <- ggplot(reliability,
                          aes(x = alpha, y = construct,
                              colour = above_threshold)) +
  geom_vline(xintercept = 0.70, colour = pal$grey, linewidth = 0.4,
             linetype = "longdash") +
  geom_segment(aes(x = 0.70, xend = alpha, yend = construct),
               linewidth = 1.5, alpha = 0.4) +
  geom_point(size = 6) +
  geom_text(aes(label = sprintf("%.3f", alpha), x = alpha + 0.015),
            hjust = 0, size = 4.5, fontface = "bold", show.legend = FALSE) +
  scale_colour_manual(
    values = c("TRUE" = pal$sig, "FALSE" = pal$lf),
    labels = c("TRUE" = "Above threshold", "FALSE" = "Below threshold"),
    name   = NULL
  ) +
  scale_x_continuous(limits = c(0.6, 1.05),
                     breaks = seq(0.6, 1.0, 0.1)) +
  annotate("text", x = 0.715, y = 0.5, label = "0.70",
           colour = pal$grey, size = 3.5, hjust = 0, fontface = "italic") +
  labs(
    title    = "All scales demonstrate acceptable internal consistency",
    subtitle = "Cronbach's alpha coefficients | Dashed line: commonly accepted threshold (0.70)",
    x = expression(paste("Cronbach's ", alpha)),
    y = NULL
  ) +
  theme(
    panel.grid.major.y = element_blank(),
    panel.grid.major.x = element_line(colour = "#EBEBEB", linewidth = 0.3),
    legend.position    = "none"
  )

save_fig(fig_reliability, "fig_02_reliability.png", width = 9, height = 4.5)

cat("[reliability] Figure saved.\n")
