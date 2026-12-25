# Portfolio figure based on Table 2 of the course report.
# Run with Rscript. Set an optional output path as the first argument.
library(ggplot2)

script <- sub("^--file=", "", grep("^--file=", commandArgs(), value = TRUE))
folder <- if (length(script)) dirname(normalizePath(script[1])) else "."
args <- commandArgs(trailingOnly = TRUE)
dest <- if (length(args)) args[1] else file.path(folder, "snp-counts-preview.png")

d <- read.csv(file.path(folder, "snp-counts.csv"))
stopifnot(all(c("year", "genomes", "mean_snps", "minimum", "maximum") %in% names(d)),
          !anyNA(d), !anyDuplicated(d$year), all(d$genomes > 0),
          all(d$minimum <= d$mean_snps & d$mean_snps <= d$maximum))
d <- d[order(d$year), ]
d$label <- sprintf("%s  (n = %d)", d$year, d$genomes)
d$label <- factor(d$label, levels = rev(d$label))
d$annotation <- sprintf("%.1f   (%d–%d)", d$mean_snps, d$minimum, d$maximum)

chart <- ggplot(d, aes(y = label)) +
  geom_segment(aes(x = minimum, xend = maximum, yend = label),
               linewidth = 2.1, colour = "#82BFB6", lineend = "round") +
  geom_point(aes(x = mean_snps), size = 3.9, shape = 21, fill = "#005C58",
             colour = "white", stroke = 0.8) +
  geom_text(aes(x = Inf, label = annotation), hjust = 1, colour = "#17394B",
            size = 4.1, fontface = "bold") +
  scale_x_continuous(breaks = seq(0, 250, 50), limits = c(-6, 367),
                     expand = expansion(mult = c(0.01, 0.02))) +
  labs(title = "SNP counts relative to the 2007 reference",
       subtitle = "Each dot marks the mean. The line spans the observed range.",
       x = "SNPs per genome", y = NULL,
       caption = "The reference itself is excluded from the 2007 group.   •   Source: Table 2") +
  theme_minimal(base_size = 12) +
  theme(panel.grid.minor = element_blank(), panel.grid.major.y = element_blank(),
        axis.text.y = element_text(face = "bold", colour = "#17394B"),
        plot.title.position = "plot", plot.caption.position = "plot",
        plot.title = element_text(face = "bold", colour = "#17394B"),
        plot.subtitle = element_text(colour = "#475F6D", margin = margin(b = 13)),
        plot.caption = element_text(hjust = 0, colour = "#475F6D", margin = margin(t = 12)),
        plot.margin = margin(16, 20, 16, 20))

ggsave(dest, plot = chart, width = 9.4, height = 3.9, dpi = 180, bg = "white")
