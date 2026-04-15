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

#if we want to print and save rhe above variable then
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



