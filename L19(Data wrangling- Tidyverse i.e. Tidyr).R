
##########################################################################################################
# L19- Tidyverse- TIBBLES = are modified data frames which tweak some of the older features from data frames.
##########################################################################################################
library(tibble)
as_tibble(iris)
#we can see we have the same data fram but different features


# we can also create a tibble from scratch by using (tibble)
tibble(
  x = 1:5,
  y = 1,
  z = x ^ 2+y
)

# we can also use (tibble) for basic data table creation
tribble(
  ~genea, ~geneb, ~genec,
  ######################
  110,      112,     114,
  6,        5,       4
)



# Tibbles are built to not overwhelm your console when printing data, only showing the first few lines
#this is how a data frame prints
print(by_day)
as.data.frame(by_day)
head(by_day)

nycflights13::flights %>%
  print(n=10, width = Inf)


################################################
# Subsetting tibbles- similar to data.frames
################################################

df_tibble <- tibble(nycflights13::flights)
df_tibble

# we can subset by column name using the '$'
df_tibble$carrier

# we can also subset by position using '[[]]'
df_tibble[[2]]

#if we want to choose this in a pipe, we need to use the '.' placeholder
df_tibble %>%
  .$carrier

# some older function do not like tibbles, thus we might have to change them back to data frame.
class(df_tibble)
df_tibble_2 <- as.as.data.frame(df_tibble)
class(df_tibble_2)
df_tibble
head(df_tibble_2)
####################
# L19- Tidyr
###################

library(tidyverse)
#how do we make a tidy data set? It follows 3 rules 1. each variable must have it's own column 2. each observation have it's own row and 3. each value has it's own cell
# it is impossible to satisfy all the rules

# This leads to following instructions for tidy data-:
# - put each data set into tibble
# - put each variable into a column
# - profit

# picking one consistent method of data storage makes for easier understanding of our code and what is happening "under the hood" or behind the scene

# lets now look at working with tibbles
bmi <- tibble(women)

bmi %>%
  mutate(bmi = (703 * weight)/(height)^2)



###################################
# Spreading and Gathering
##################################

# if data set don't fit well into a tibble then we'll use the built-in data from tidyverse for this part
table4a
#this data shows, we have 1 variable column i.e. country but column b and c are two of the same. Thus, there are two observation in each row 

# to fix this, we can use gather function
table4a %>%
  gather('1999', '2000', key = 'year', value = 'cases')


# 've a another e.g.
table4b
#as we have again same problem in table 4b
table4b %>%
  gather('1999', '2000', key = 'year', value = 'population')


# if we want to join the above changed and save 2 tables, we will use "dplyr"
table4a <- table4a %>%
  gather('1999', '2000', key = 'year', value = 'cases')
table4b <- table4b%>%
  gather('1999', '2000', key = 'year', value = 'population')

left_join(table4a, table4b)

