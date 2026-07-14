# ──────────────────────────────────────────────────────────────
# 00_setup.R
# Packages, custom theme, and colour palette
# ──────────────────────────────────────────────────────────────

library(ggplot2)
library(dplyr)
library(tidyr)
library(readr)
library(psych)
library(scales)
library(patchwork)

# ── Colour palette ────────────────────────────────────────────
pal <- list(
  tf     = "#2171B5",
  ts     = "#41AB5D",
  lf     = "#FD8D3C",
  ps     = "#6A51A3",
  grey   = "#969696",
  light  = "#F0F0F0",
  text   = "#333333",
  sig    = "#2171B5",
  nonsig = "#BDBDBD",
  accept = "#2171B5",
  reject = "#969696"
)

construct_colours <- c(
  "Transformational" = pal$tf,
  "Transactional"    = pal$ts,
  "Laissez-faire"    = pal$lf,
  "Project Success"  = pal$ps
)

# ── Custom ggplot2 theme (storytelling-with-data aesthetic) ───
theme_swd <- function(base_size = 13) {
  theme_minimal(base_size = base_size) +
    theme(
      text               = element_text(colour = pal$text),
      plot.title          = element_text(face = "bold", size = rel(1.2), hjust = 0,
                                         margin = margin(b = 4)),
      plot.subtitle       = element_text(colour = "#666666", size = rel(0.9), hjust = 0,
                                         margin = margin(b = 12)),
      plot.caption        = element_text(colour = "#999999", size = rel(0.7),
                                         hjust = 1, margin = margin(t = 10)),
      axis.title          = element_text(size = rel(0.9), colour = "#555555"),
      axis.title.y        = element_text(margin = margin(r = 10)),
      axis.title.x        = element_text(margin = margin(t = 10)),
      axis.text           = element_text(colour = "#555555", size = rel(0.85)),
      panel.grid.major.y  = element_line(colour = "#EBEBEB", linewidth = 0.4),
      panel.grid.major.x  = element_blank(),
      panel.grid.minor    = element_blank(),
      legend.position     = "bottom",
      legend.title        = element_text(size = rel(0.85)),
      legend.text         = element_text(size = rel(0.8)),
      plot.margin         = margin(15, 15, 10, 15),
      strip.text          = element_text(face = "bold", hjust = 0, size = rel(0.95)),
      panel.spacing       = unit(1, "lines")
    )
}

theme_set(theme_swd())

# ── Output helpers ────────────────────────────────────────────
fig_dir <- "figures"
if (!dir.exists(fig_dir)) dir.create(fig_dir, recursive = TRUE)

save_fig <- function(plot, filename, width = 10, height = 6) {
  ggsave(
    filename = file.path(fig_dir, filename),
    plot     = plot,
    width    = width,
    height   = height,
    dpi      = 300,
    bg       = "white"
  )
  cat("  Saved:", file.path(fig_dir, filename), "\n")
}

cat("[setup] Packages loaded, theme applied.\n")
