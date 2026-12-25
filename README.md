# Comparative genomics across three outbreaks

**Adeen Aslam and Navdeep Sidhu** · BIOL 469 · University of Waterloo

We compared 28 Bundibugyo virus (BDBV) genomes from the 2007, 2012 and 2026 outbreaks. We wanted to know whether the genomes clustered by outbreak year and how confidently we could resolve the relationships among those groups.

[Read the one-page brief](project-brief.pdf) · [View the results table](results/branch-support.csv) · [Sources and credits](REFERENCES.md)

## What the tree showed

**The genomes clustered strongly by outbreak year.** Each of the three groups had at least 98% bootstrap support. The branch joining the 2012 and 2026 groups had only 55% support, leaving the order in which the three groups diverged uncertain.

![Bootstrap support was 98% for 2007, 99% for 2012, 100% for 2026 and 55% for the branch joining 2012 and 2026.](results/branch-support.png)

## Figures from the report

| Figure | What to look for |
| --- | --- |
| [1 · Outbreak tree](results/outbreak-tree.png) | Colours distinguish the three outbreak years. The percentages show support for each grouping. Branch lengths are schematic. |
| [3 · Regional comparison](results/regional-comparison.png) | Dashed lines show the genome-wide averages. The whiskers show the range across the five 2026 samples. |
| [5 · Mean divergence](results/mean-divergence.png) | Each line connects the nucleotide and amino acid estimates for the same gene. |

## Limits of the comparison

Half of the genomes came from 2012, while only five came from 2026. Those five formed a distinct group, but they may represent only part of the diversity present during that outbreak. The tree alone cannot establish how the outbreaks began.

## My contribution

**Adeen Aslam** · I used R and Python to compare genomic variation and visualize the results. I assessed support for the outbreak groupings and co-authored the course report with Navdeep Sidhu.
