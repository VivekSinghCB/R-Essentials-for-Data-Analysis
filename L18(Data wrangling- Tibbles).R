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














###################
# MUtate
##################

#want to add new column to our data frame, we can use mutate() function
#lets make a small data frame so we can see what we are doing

my_data_small <- select(my_data, year:day, distance, air_time)

#lets calculate the speed of the flight 
mutate(my_data_small, speed = distance / air_time * time 60)
my_data_small <- mutate(my_data_small, speed = distance / air_time * time 60)

#if we want to create a new dataframe with our own calculation use the function, (transmute) i.e. uses data from master data set to create another
airspeed <- transmute(my_data_small, speed = distance / air_time * time 60 , speed2 = distance / air_time)


###############################
# summarize and by_group()
###############################

# we can summarize to run a function on a data column to get a single return
# where; na= not applicable, rm=remove (it will remove all NA)
summarize(my_data, delay = mean(dep_delay, na.nm = TRUE))
#we can see avg. delay is about 12.6 min


#we can gain additional value in summarize by pairing it with by_group()
by_day <- group_by(my-data, year, month, day)
summarize(by_day, delay = mean(dep_delay, na.nm = TRUE))
# we can see now have the delay by the days of the year




###############################
# Missing data
###############################

# what if we don't tell R what to do with missing data
summarize(by_day, delay = mean(dep_delay))

#we can also filter our data based on NA(which in this was cancelled flights), != means not
not_cancelled <- filter(my-data, !is.na(dep_delay), !is.na(arr_delay))

# lets run summarize on this data(CAYTION- It will show the same result as we have removed na.rm=TRUE)
summarize(not_cancelled, delay = (dep_delay))






###############################
# Counts
###############################

# we can also count the number of variables that are NA in our data set
sum(is.na(my_data$dep_delay))

#we can also count the number of variables that are not NA in our data set
sum(!is.na(my_data$dep_delay))






###############################
# Piping
###############################

# with tibble data set, we can pipe results to get rid of the need to use the $ sign 
# we can then summarize the number of flights by minutes delayed

my_data %>%
  group_by(year, month, day) %>%
  summarize(mean = mean(dept_time, na.nm = TRUE))














##########################################################################################################
# L18- Tidyverse- TIBBLES = are modified data frames which tweak some of the older features from data frames.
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










