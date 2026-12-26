# Figure guide

Each folder explains one figure from the report and links its supporting material. The original chart exports for Figures 1, 3 and 5 remain in [results](../results/) so earlier links keep working.

## Research poster

[BDBV comparative analysis - BIOL 469](BDBV%20comparative%20analysis%20-%20BIOL%20469.pdf) (PDF)

## Figures

| Figure | Subject | Files |
| --- | --- | --- |
| [1](01-phylogeny/) | Phylogenetic clades | Tree and branch support |
| [2](02-snps/) | Single nucleotide differences | Outbreak summary chart, CSV and [R code](02-snps/plot.R) |
| [3](03-regions/) | Regional variation | Original PNG and PDF, chart values and [R code](03-regions/plot.R) |
| [4](04-coding-effects/) | Predicted coding effects | Two circular plots and the SnpEff summary by outbreak |
| [5](05-divergence/) | Pairwise divergence | Original plot, two summary tables and [R code](05-divergence/plot.R) |

## Rendering the charts

The plotting examples use R with ggplot2. They read the small summary CSV files in their own folders. The first chart below is a new visualization of Table 2. The other two adapt the plotting sections of the original project scripts.

From the repository root, run any one of the following commands.

```sh
Rscript figures/02-snps/plot.R
Rscript figures/03-regions/plot.R
Rscript figures/05-divergence/plot.R
```

Each script writes a new preview PNG alongside the script. To choose a different destination, pass the output filename as the first argument, for example `Rscript figures/03-regions/plot.R regions.png`.

The examples were checked with R 4.5.2 and ggplot2 4.0.4. Fonts and spacing may vary across systems.

[Return to the project overview](../README.md)
