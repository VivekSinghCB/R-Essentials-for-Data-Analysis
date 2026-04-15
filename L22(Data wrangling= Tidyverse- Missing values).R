################################################
# L22 Data wrangling= Tidyverse- Missing values
################################################


##########
# Unite
##########
# what if we do inverse of seperate?
table5

table5 %>%
  unite(date, century, year)

table5 %>% 
  unite(date, century, year, sep = "")


#######################
# Missing values
#######################

# NA= explicit or just no entry (implicit)

gene_data <- tibble(
  gene = c('a', 'a', 'a', 'a', 'b', 'b', 'b'),
  nuc = c(20, 22, 24, 25, NA, 42, 67),  
  run = c(1,2,3,4,2,3,4)
)

gene_data
#So,
# The nucleo. count for gene b run 2 is explicit missing
# The nucleo. count for gene b run 1 is implicitly missing

# one way we can make implicit missing values explicit is by putting runs in columns
gene_data %>%
  spread(gene, nuc)

# If we want to remove missing values, we can use spread and gather and na.rm = TRUE
gene_data %>%
  spread(gene, nuc) %>%
  gather(gene, nuc, 'a':'b', na.rm = TRUE)

# another way we can make the missing implicit values explicit, is complete()
gene_data %>%
  complete(gene, nuc)

# sometimes, an NA is to represent a value being carried forward
treatment <- tribble(
  ~person,          ~treatment,      ~response,
  ##############################################
  "Issac",           1,                 7,
  NA,                2,                10,
  NA,                3,                 9,
  "VDB",             1,                 8,
  "NA",              2,               11,
  "NA",              3,               10,
)
treatment

# we can use here the fil() option
treatment %>%
  fill(person)

