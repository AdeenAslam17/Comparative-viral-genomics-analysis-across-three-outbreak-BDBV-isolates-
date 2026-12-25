# Plotting section adapted from bdbv_region_analysis.R for the displayed means and ranges.
# The row order in the CSV determines the order of categories in the chart.
library(ggplot2)

script <- sub("^--file=", "", grep("^--file=", commandArgs(), value = TRUE))
folder <- if (length(script)) dirname(normalizePath(script[1])) else "."
args <- commandArgs(trailingOnly = TRUE)
dest <- if (length(args)) args[1] else file.path(folder, "regional-preview.png")

d <- read.csv(file.path(folder, "chart-values.csv"))
stopifnot(all(c("comparison", "unit", "display_count", "mean_rate_per_kb",
                "min_rate_per_kb", "max_rate_per_kb") %in% names(d)),
          !anyDuplicated(d[c("comparison", "unit")]))
wg <- subset(d, unit == "Whole genome")
plot_d <- subset(d, unit != "Whole genome")
stopifnot(nrow(wg) == 2L, !anyNA(plot_d), all(table(plot_d$unit) == 2L),
          all(plot_d$min_rate_per_kb <= plot_d$mean_rate_per_kb),
          all(plot_d$max_rate_per_kb >= plot_d$mean_rate_per_kb))
units <- unique(plot_d$unit)
labels <- vapply(units, function(u) {
  block <- plot_d[plot_d$unit == u, ]
  counts <- format(block$display_count[order(block$comparison)], big.mark = ",", trim = TRUE)
  paste0(u, "\n", paste(counts, collapse = " | "))
}, character(1))
plot_d$unit <- factor(plot_d$unit, levels = units, labels = labels)

palette <- c("2026 vs 2007" = "#4C9F38", "2026 vs 2012" = "#E8924A")
dodge <- position_dodge(0.8)
p <- ggplot(plot_d, aes(unit, mean_rate_per_kb, fill = comparison)) +
  geom_col(position = dodge, width = 0.75) +
  geom_errorbar(aes(ymin = min_rate_per_kb, ymax = max_rate_per_kb),
                position = dodge, width = 0.25) +
  geom_hline(data = wg, aes(yintercept = mean_rate_per_kb, colour = comparison),
             linetype = "dashed", show.legend = FALSE) +
  scale_fill_manual(values = palette) +
  scale_colour_manual(values = palette) +
  labs(x = "Coding sequences and pooled noncoding regions\nComparable bases for each comparison (vs 2007 | vs 2012)",
       y = "Differences per 1,000 comparable bases", fill = NULL,
       caption = "Bars show means and whiskers show the range across the five 2026 samples. Dashed lines show the whole-genome averages.") +
  theme_bw(base_size = 12) +
  theme(legend.position = "top", axis.text.x = element_text(size = 8),
        plot.caption = element_text(hjust = 0, size = 9))

ggsave(dest, plot = p, width = 13, height = 5.5, dpi = 200, bg = "white")
