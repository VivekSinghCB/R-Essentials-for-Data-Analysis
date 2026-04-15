########################################################
# L20- Data wranglingh-: Tidyverse- Separate and Gather
########################################################



#####################################
# Spreading- opposite of gathering
#####################################

table2
# there is redudnant info in column 1 and 2
# we can fix that by combining rows 1&2, 3&4 etc.
spread(table2, key =type, value =count)
# so we are doing 'type' key into columns, the values is what becomes rows/observations

# In summary; spread= makes long tbale shorter and wider and gather= makes tabke narrower and longer



##########################
# Seperating and pull
#########################

# what happens when we have two observation stuck in one column?
table3

# we can see from above, the rate is just the population and cases combined so we can fix this by following
table3 %>%
  separate(rate, into = c("cases","population"))

# but still the column type is not corrected, so we will do
table3 %>%
  separate(rate, into = c("cases","populate"), conver = TRUE)

# We can actuallt specify that what we want to seperate
table3 %>%
  separate(rate, into = c("cases","populate"), sep = "/", conver = TRUE)
# let's make it more tidy
table3 %>%
  separate(
  year,
  into = c("century", "year"),
  convert= TRUE,
  sep = 2
  )
