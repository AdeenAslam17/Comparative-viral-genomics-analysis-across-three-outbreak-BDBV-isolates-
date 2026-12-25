# Comparative genomics of Bundibugyo virus across three outbreaks

**Adeen Aslam and Navdeep Sidhu** · BIOL 469 Genomics · University of Waterloo

How distinct were the Bundibugyo virus (BDBV) isolates from the 2007, 2012 and 2026 outbreaks, and how evenly did genetic differences occur across the genome?

We compared **28 genomes** from three outbreaks. The isolates clustered by outbreak year, and the amount of variation differed across genomic regions. In both comparisons with 2026, the pooled untranslated regions of messenger RNA showed about **1.7 times** as many differences per 1,000 comparable bases as the genome overall.

[One-page research brief](project-brief.pdf) · [Figures and R code](figures/) · [Sources and credits](REFERENCES.md)

## Three primary analyses

### 1. Phylogenetic clades

The 9 genomes from 2007, 14 from 2012 and 5 from 2026 formed three distinct groups. The tree placed the 2012 and 2026 groups closest together, although their branching order remains uncertain.

[Figure 1 · Tree and supporting table](figures/01-phylogeny/)

### 2. Single nucleotide polymorphisms

Relative to the 2007 reference, the 2012 genomes averaged **240 SNPs per genome** and the 2026 genomes averaged **220**. The other eight 2007 genomes averaged 1.1. These counts describe differences from one reference and cannot establish a mutation rate.

[Figure 2 · Outbreak summary from Table 2](figures/02-snps/) · [R plot](figures/02-snps/plot.R) · [Counts](figures/02-snps/snp-counts.csv)

### 3. Regional variation

We compared regions of different lengths using differences per 1,000 comparable bases. The genome-wide averages were similar across the two comparisons, but those averages concealed substantial regional variation.

![Regional comparisons with dashed lines marking the two whole-genome averages. Both sets of pooled mRNA untranslated regions exceed their respective averages.](results/regional-comparison.png)

[Figure 3 · Regional comparison](figures/03-regions/) · [R plot](figures/03-regions/plot.R) · [Chart data](figures/03-regions/chart-values.csv) · [PDF](figures/03-regions/regional-comparison.pdf)

## Two supporting analyses

| Question | Finding | Materials |
| --- | --- | --- |
| Which coding changes were predicted to alter an amino acid? | SnpEff classified more distinct coding SNPs as synonymous only than missense only in both 2012 and 2026. | [Figure 4 · Both charts](figures/04-coding-effects/) · [Summary](figures/04-coding-effects/SnpEff_summary_by_outbreak.csv) |
| Did nucleotide and amino acid divergence follow the same pattern? | The 2026 comparison with 2012 had slightly higher coding nucleotide divergence and slightly lower amino acid divergence than the comparison with 2007. | [Figure 5 · Pairwise comparisons](figures/05-divergence/) · [R plot](figures/05-divergence/plot.R) · [Summary](figures/05-divergence/comparison-summary.csv) |

## Interpretation and scope

Only five genomes represented 2026, and the same five appear in both historical comparisons. Regions with fewer comparable bases are more sensitive to individual differences. These observations describe the sampled isolates. The predicted coding effects do not establish changes in protein function.

**My contribution · Adeen Aslam**  
I used R and Python to compare and visualize genomic variation, evaluated the phylogenetic groupings and co-authored the report with Navdeep Sidhu.

The R scripts draw charts from the accompanying summary tables. The [figure guide](figures/) distinguishes the original report figures from the new summary chart and explains how to run the plotting examples.
