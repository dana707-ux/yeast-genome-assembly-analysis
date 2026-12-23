
# Yeast Genome Assembly Analysis
# Danah Alghamdi

# QUAST results
methods <- c("Hifiasm", "Flye")
genome_fraction <- c(75.083, 99.588)

barplot(genome_fraction,
        names.arg = methods,
        col = c("#D97757", "#29868B"),
        ylim = c(0, 110),
        main = "Genome Assembly Comparison",
        ylab = "Genome Fraction (%)",
        border = NA)

# BUSCO results
busco <- matrix(c(
  75.9, 3.4, 0, 20.7,
  93.9, 5.9, 0, 0.2,
  94.1, 5.9, 0, 0
), nrow = 4)

rownames(busco) <- c("Single-copy", "Duplicated",
                     "Fragmented", "Missing")

colnames(busco) <- c("Hifiasm", "Flye", "Reference")

barplot(busco,
        col = c("#49B5DB", "#217DAD",
                "#EACB43", "#E54B4B"),
        ylim = c(0, 120),
        main = "BUSCO Gene Completeness",
        ylab = "BUSCO (%)",
        border = NA,
        legend.text = TRUE,
        args.legend = list(x = "top", bty = "n",
                           cex = 0.7, horiz = TRUE))

