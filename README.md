# Comparative Quality Assessment of Yeast Genome Assemblies

**Danah Alghamdi | Bioinformatics portfolio project | December 2026**

## Overview
A hands-on, tutorial-based comparison of two public *Saccharomyces cerevisiae* INSC1019 assemblies (Hifiasm and Flye) against the S288C reference. QUAST and BUSCO were executed in Galaxy Europe; R was used to visualize the exported results in Posit Cloud.

## Results

| Metric | Hifiasm | Flye | Reference |
|---|---:|---:|---:|
| Genome fraction (%) | 75.083 | 99.588 | — |
| Complete BUSCO (%) | 79.3 | 99.8 | 100 |
| Missing BUSCO (%) | 20.7 | 0.2 | 0 |
| N50 (bp) | 956,944 | 929,061 | — |
| Contigs | 19 | 26 | — |

Flye provides greater completeness for these inputs; Hifiasm has fewer contigs and higher N50. The reference is a different strain, and this single comparison cannot establish universal superiority.

![QUAST comparison](figures/QUAST_Comparison.png)
![BUSCO comparison](figures/BUSCO_Comparison.png)

## Reproduce
1. Download the four public files from [Zenodo](https://doi.org/10.5281/zenodo.6947782).
2. Follow the [Galaxy Training Network tutorial](https://gxy.io/GTN:T00028), comparing both assembly FASTA inputs against S288C using QUAST 5.3.0+galaxy3 (minimum contig 500 bp and alignment identity 95%, PacBio reads supplied).
3. Run BUSCO 6.1.0+galaxy2 separately on both assemblies and the reference: genome mode, Miniprot, Saccharomycetes, OrthoDB 12.2.
4. Open scripts/genome_analysis.R in RStudio and run it. The base-R script uses manually transcribed results to create the comparison plots. No extra packages are necessary.

## Files
- [Scientific report](Yeast_Genome_Assembly_Analysis.pdf)
- scripts/ — original R code
- figures/ — original R plots
- results/ — original Galaxy QUAST and BUSCO exports

## Data attribution
Cormier, A., Leroi, L., Bretaudeau, A., Robin, S., & Corre, E. (2022). Training material for Genome assembly quality control (Galaxy Training Network tutorial). Zenodo. DOI: 10.5281/zenodo.6947782 (CC BY 4.0). The public sequence inputs are linked, not included. This project evaluates supplied assemblies; it does not claim de novo assembly, sequencing, or original algorithm development. See the report for full scientific references and limitations.
