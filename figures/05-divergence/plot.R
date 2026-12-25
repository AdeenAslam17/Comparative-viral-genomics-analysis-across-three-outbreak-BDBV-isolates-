# Display-only adaptation of the original BDBV_pairwise_divergence.R figure.
# Each row already contains the two percentages displayed in the report.
library(ggplot2)

script <- sub("^--file=", "", grep("^--file=", commandArgs(), value = TRUE))
folder <- if (length(script)) dirname(normalizePath(script[1])) else "."
args <- commandArgs(trailingOnly = TRUE)
dest <- if (length(args)) args[1] else file.path(folder, "divergence-preview.png")

plot_data <- read.csv(file.path(folder, "chart-values.csv"))
stopifnot(all(c("gene", "comparison", "nt_divergence_pct", "aa_divergence_pct") %in% names(plot_data)),
          !anyNA(plot_data), !anyDuplicated(plot_data[c("gene", "comparison")]),
          all(plot_data$nt_divergence_pct >= 0), all(plot_data$aa_divergence_pct >= 0))
plot_data$gene <- factor(plot_data$gene, levels = rev(unique(plot_data$gene)))

figure <- ggplot(plot_data, aes(y = gene)) +
  geom_segment(aes(x = nt_divergence_pct, xend = aa_divergence_pct, yend = gene),
               colour = "#c0cbd0", linewidth = 0.85) +
  geom_point(aes(x = nt_divergence_pct, colour = "Nucleotide", shape = "Nucleotide"), size = 3.0) +
  geom_point(aes(x = aa_divergence_pct, colour = "Amino acid", shape = "Amino acid"), size = 3.0) +
  facet_wrap(~ comparison, nrow = 1) +
  scale_colour_manual(NULL, values = c(Nucleotide = "#006D83", "Amino acid" = "#BA5124"),
                      breaks = c("Nucleotide", "Amino acid")) +
  scale_shape_manual(NULL, values = c(Nucleotide = 16, "Amino acid" = 17),
                     breaks = c("Nucleotide", "Amino acid")) +
  scale_x_continuous(limits = c(0, NA), expand = expansion(mult = c(0.02, 0.08))) +
  labs(x = "Mean pairwise divergence (%)", y = NULL) +
  theme_minimal(base_size = 12) +
  theme(panel.grid.major.y = element_blank(), panel.grid.minor = element_blank(),
        strip.text = element_text(face = "bold"), legend.position = "bottom",
        panel.spacing.x = grid::unit(1.5, "lines"), axis.text = element_text(colour = "#263942"))

ggsave(dest, plot = figure, width = 8.2, height = 4.3, dpi = 300, bg = "white")
