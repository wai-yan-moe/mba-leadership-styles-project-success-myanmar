# ──────────────────────────────────────────────────────────────
# 02_descriptive_analysis.R
# Demographics, item-level means, dimension means, construct comparison
# ──────────────────────────────────────────────────────────────

if (!exists("df")) source("R/01_data_preparation.R")

cat("\n── Descriptive Analysis ────────────────────────────────\n")

# ═══════════════════════════════════════════════════════════════
# Figure 1: Demographics
# ═══════════════════════════════════════════════════════════════

make_demo_bar <- function(data, var, title, fill = pal$tf, ordinal = FALSE) {
  counts <- data %>%
    count(.data[[var]]) %>%
    mutate(pct = n / sum(n) * 100)

  if (ordinal) {
    counts[[var]] <- factor(counts[[var]], levels = rev(levels(data[[var]])))
  } else {
    counts <- counts %>% arrange(pct)
    counts[[var]] <- factor(counts[[var]], levels = counts[[var]])
  }

  ggplot(counts, aes(x = pct, y = .data[[var]])) +
    geom_col(fill = fill, alpha = 0.75, width = 0.55) +
    geom_text(aes(label = sprintf("%.1f%%", pct)),
              hjust = -0.15, size = 3.5, colour = pal$text) +
    scale_x_continuous(expand = expansion(mult = c(0, 0.25)), labels = NULL) +
    labs(title = title, x = NULL, y = NULL) +
    theme_swd(base_size = 11) +
    theme(
      panel.grid.major.y = element_blank(),
      panel.grid.major.x = element_blank(),
      plot.title = element_text(size = 12, margin = margin(b = 6))
    )
}

p1 <- make_demo_bar(df, "gender", "Gender", fill = pal$tf)
p2 <- make_demo_bar(df, "age", "Age Group", fill = pal$ts, ordinal = TRUE)
p3 <- make_demo_bar(df, "education", "Academic Qualification", fill = pal$ps, ordinal = TRUE)
p4 <- make_demo_bar(df, "experience", "Working Experience", fill = pal$lf, ordinal = TRUE)
p5 <- make_demo_bar(df, "job_level", "Job Level", fill = "#3CAEA3")

fig_demo <- wrap_plots(p1, p2, p3, p4, p5, plot_spacer(), ncol = 3) +
  plot_annotation(
    title    = "Respondent Profile",
    subtitle = "Survey of 91 CSO employees from Rakhine State, Myanmar (October 2022)",
    theme    = theme_swd() &
      theme(plot.title = element_text(size = 16),
            plot.subtitle = element_text(size = 12))
  )

save_fig(fig_demo, "fig_01_demographics.png", width = 14, height = 9)

# ═══════════════════════════════════════════════════════════════
# Figure 3: Item-level means
# ═══════════════════════════════════════════════════════════════

item_stats <- data.frame(
  item = names(item_labels),
  mean = sapply(names(item_labels), function(x) mean(df[[x]], na.rm = TRUE)),
  sd   = sapply(names(item_labels), function(x) sd(df[[x]], na.rm = TRUE)),
  stringsAsFactors = FALSE
) %>%
  mutate(
    construct = case_when(
      grepl("^TF", item) ~ "Transformational",
      grepl("^TS", item) ~ "Transactional",
      grepl("^LF", item) ~ "Laissez-faire",
      grepl("^PS", item) ~ "Project Success"
    ),
    label = item_labels[item],
    construct = factor(construct,
                       levels = c("Transformational", "Transactional",
                                  "Laissez-faire", "Project Success")),
    facet_label = paste(label, construct, sep = "___"),
    facet_label = reorder(facet_label, mean)
  )

cat("\nItem-level means:\n")
item_stats %>%
  arrange(construct, desc(mean)) %>%
  select(item, label, mean, sd, construct) %>%
  as.data.frame() %>%
  print()

fig_items <- ggplot(item_stats,
                    aes(x = mean, y = facet_label, colour = construct)) +
  geom_vline(xintercept = 3, colour = "#D0D0D0", linewidth = 0.4,
             linetype = "longdash") +
  geom_segment(aes(x = mean - sd, xend = mean + sd, yend = facet_label),
               linewidth = 0.4, alpha = 0.35) +
  geom_point(size = 2.8) +
  geom_text(aes(label = sprintf("%.2f", mean)),
            hjust = -0.4, size = 2.8, show.legend = FALSE) +
  facet_grid(construct ~ ., scales = "free_y", space = "free_y") +
  scale_colour_manual(values = construct_colours) +
  scale_x_continuous(limits = c(1, 5.3), breaks = 1:5,
                     labels = c("1\nStrongly\nDisagree", "2\nDisagree",
                                "3\nNeutral", "4\nAgree",
                                "5\nStrongly\nAgree")) +
  scale_y_discrete(labels = function(x) gsub("___.*$", "", x)) +
  labs(
    title    = "Level of agreement across all survey items",
    subtitle = "Mean values with standard deviation bars | Dashed line: neutral point (3.0)",
    x = NULL, y = NULL
  ) +
  theme(
    legend.position    = "none",
    panel.grid.major.y = element_blank(),
    strip.background   = element_rect(fill = "#F5F5F5", colour = NA),
    strip.text         = element_text(margin = margin(6, 0, 6, 6))
  )

save_fig(fig_items, "fig_03_item_means.png", width = 10, height = 14)

# ═══════════════════════════════════════════════════════════════
# Figure 4: Construct comparison
# ═══════════════════════════════════════════════════════════════

construct_stats <- data.frame(
  construct = c("Transformational", "Transactional", "Laissez-faire", "Project Success"),
  mean = c(mean(df$TF_mean), mean(df$TS_mean), mean(df$LF_mean), mean(df$PS_mean)),
  sd   = c(sd(df$TF_mean), sd(df$TS_mean), sd(df$LF_mean), sd(df$PS_mean))
) %>%
  mutate(
    construct = factor(construct,
                       levels = c("Transformational", "Transactional",
                                  "Laissez-faire", "Project Success")),
    agreement = ifelse(mean >= 3.0, "Agree", "Disagree"),
    fill_col  = construct_colours[as.character(construct)]
  )

cat("\nOverall construct means:\n")
print(construct_stats[, c("construct", "mean", "sd", "agreement")])

fig_constructs <- ggplot(construct_stats,
                         aes(x = construct, y = mean, fill = construct)) +
  geom_hline(yintercept = 3, colour = "#D0D0D0", linewidth = 0.4,
             linetype = "longdash") +
  geom_col(width = 0.6, alpha = 0.85) +
  geom_errorbar(aes(ymin = mean - sd, ymax = mean + sd),
                width = 0.15, linewidth = 0.5, colour = pal$grey) +
  geom_text(aes(label = sprintf("%.2f", mean)),
            vjust = -0.8, size = 4.5, fontface = "bold", colour = pal$text) +
  geom_text(aes(label = agreement, y = 0.3),
            size = 3.5, colour = "white", fontface = "italic") +
  scale_fill_manual(values = construct_colours) +
  scale_y_continuous(limits = c(0, 5.2), breaks = 0:5,
                     expand = expansion(mult = c(0, 0.05))) +
  annotate("text", x = 4.6, y = 3.35, label = "Neutral (3.0)",
           colour = "#AAAAAA", size = 3, hjust = 1) +
  labs(
    title    = "Respondents disagreed only with laissez-faire leadership",
    subtitle = "Overall mean values with standard deviation | 5-point Likert scale",
    x = NULL, y = "Mean"
  ) +
  theme(legend.position = "none")

save_fig(fig_constructs, "fig_04_construct_comparison.png", width = 9, height = 6)

# ═══════════════════════════════════════════════════════════════
# Figure 5: Dimension-level means
# ═══════════════════════════════════════════════════════════════

dim_stats <- data.frame(
  dimension = c(
    "Inspirational motivation", "Idealised influence",
    "Intellectual stimulation", "Individualised consideration",
    "Management by exception (Active)", "Contingent reward",
    "Management by exception (Passive)"
  ),
  construct = c(rep("Transformational", 4), rep("Transactional", 3)),
  mean = c(
    mean(df$TF_inspirational), mean(df$TF_idealised),
    mean(df$TF_intellectual), mean(df$TF_individual),
    mean(df$TS_active), mean(df$TS_contingent), mean(df$TS_passive)
  ),
  sd = c(
    sd(df$TF_inspirational), sd(df$TF_idealised),
    sd(df$TF_intellectual), sd(df$TF_individual),
    sd(df$TS_active), sd(df$TS_contingent), sd(df$TS_passive)
  ),
  stringsAsFactors = FALSE
) %>%
  mutate(
    construct = factor(construct, levels = c("Transformational", "Transactional")),
    dimension = reorder(dimension, mean)
  )

cat("\nDimension-level means:\n")
dim_stats %>% arrange(construct, desc(mean)) %>% print()

fig_dims <- ggplot(dim_stats,
                   aes(x = mean, y = dimension, colour = construct)) +
  geom_vline(xintercept = 3, colour = "#D0D0D0", linewidth = 0.4,
             linetype = "longdash") +
  geom_segment(aes(x = 3, xend = mean, yend = dimension),
               linewidth = 0.8, alpha = 0.6) +
  geom_point(size = 4.5) +
  geom_text(aes(label = sprintf("%.2f", mean)),
            hjust = -0.5, size = 4, fontface = "bold", show.legend = FALSE) +
  scale_colour_manual(values = construct_colours, name = NULL) +
  scale_x_continuous(limits = c(2.8, 4.5), breaks = seq(3, 4.5, 0.5)) +
  labs(
    title    = "Inspirational motivation ranks highest among all dimensions",
    subtitle = "Mean values by leadership style dimension",
    x = "Mean", y = NULL
  ) +
  theme(
    panel.grid.major.y = element_blank(),
    legend.position = c(0.85, 0.15)
  )

save_fig(fig_dims, "fig_05_dimension_means.png", width = 10, height = 5.5)

cat("\n[descriptive] All descriptive figures saved.\n")
