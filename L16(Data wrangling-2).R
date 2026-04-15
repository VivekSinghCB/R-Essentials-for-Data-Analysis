#Data wrangling with R

# the process of removing errors and combining complex data sets to make them more accessible and easier to analyze
#install packages from tools i.e. tidyverse and nycflights13

library(tidyverse)

my_data <- nycflights13::flights
head(my_data)

#First we will look just at the data on the october 14th
filter(my_data, month == 10, day == 14)

#if we want to subset this into a new variable then following is done
oct_14_flight <- (my_data, month == 10, day == 14)

#if we want to print and save the above variable then
(oct_14_flight_2 <- (my_data, month == 10, day == 14))

#if we want to filter based on different operators, then following 
# Equals ==
# Not equal tp !=
# Greater than >
# Less than<
# Greater than or equal to >=
# Less than or equal to <=
(flight_through_september <- (my_data, month < 10))

# We can also use logical operators to be more selective
# and &
# or |
# not !

#lets use the "or" function to pick flights in march and april
March_April_flights <- filter(my_data, month == 3 | month == 4)

# & 
March_4th_flights <- filter(my_data, month == 3 & day ==4)

# !=
Non_jan_flights <- filter(my_data, month !=1)










########################################################################
#Arrange- allows us to arrange dataset based on the variables we desire
########################################################################

arrange(my_data, year , day, month)

#in descending order
descending <- arrange(my_data, desc(year), desc(day), desc(month))
#missing values are always placed at the end of dataframe regardless of descending

########################################################################
#Select- specific column that we want to look at
########################################################################

calender <- select(my_data, year, month, day)
print(calender)

#we can also see range of column
caleder2 <- select(my_data, year:day)

#lets look at all columns through carrier
caleder3 <- select(my_data, year:carrier)

#we can also choose which column not to include (we can use -ve or ! symbol here)
everything_else <- select(my_data, -(year:day))

#there are also some other helper function to choose the column
# starts_with("xyz")----will select the value that starts with xyz 
# ends_with("xyz")------will select the value that ends with xyz 
# contains("xyz")-------will select the value that contains xyz
# matches("xyz")--------will match the identical value xyz


###########################
# Renaming
##########################

head(my_data)
rename(my_data, departure_time = dept_time)
#for permanent change- my_data2 <- rename(my_data, departure_time = dept_time)








