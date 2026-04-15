#DATA FRAMES and OBJECT, CLASSES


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







#L5 STARTS FROM HERE
print(gene)
print(HSPs)

class(gene)
class(HSPs$gene)
HSPs$gene

class(HSPs$nucleotides)
HSPs$nucleotides

class(HSPs$aminoAcids)
HSPs$aminoAcids





x <- 45-21
x
class(x)


z <- as.character(c(58,5,5,88,7,8,2,4))
z
class(z)


y <-as.character(c(8,5,32,12,74,5,95,2,14,200,78))
#try to add hahahaha....it will not because now they are in character
z+y


z2 <-c(58,5,15,88,7,8,2,4)
y2 <-c(8,5,32,12,74,2,200,78)
z2+y2
class(z2)


#converting char to numeric e.g. y and save as either by same name or we can change the name 
y <- as.numeric(y)
class(y)
