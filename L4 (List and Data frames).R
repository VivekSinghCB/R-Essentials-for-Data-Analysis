#LIST and DATA FRAMES


HSPA1A <- list(gene="HSPA1A", amino.acids=641, nucleotides=2400)
HSPA1A

#accessing just each of them
HSPA1A$gene
HSPA1A$amino.acids
HSPA1A$nucleotides

#creating list and combining them all using data frame
gene <-c("HSPA4", "HSPA5", "HSPA8", "HSP9B", "HSPA18", "HSPA3")
nucleotides <-c(2400, 5432, 5800, 21647, 8752, 4545)
aminoAcids <-c(1279, 899, 5474, 757, 651, 6051)

HSPs <- data.frame(gene, nucleotides, aminoAcids)
HSPs
#accessing from data frame
HSPs$gene
HSPs$nucleotides
HSPs$aminoAcids


#searching a specific amino acid count
HSPs$aminoAcids[HSPs$gene == "HSPA3"]
