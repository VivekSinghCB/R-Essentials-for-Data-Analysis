###############################################
# L21 Data wrangling- dplyr package
###############################################
# dplyr- allows us to join 2 data table based on common values

# mutate joins- add new variables to one data frame from matching observation in another
# filtering joins- filters observation from one data frame based on whether or not they are present in another
# set operation- treats observations as they are set elements.

library(tidyverse)
library(nycflights13)

# lets pull full carrier names based on letter codes
airlines

# lets get info. about airports
airports

# lets get info. about planes
planes

# lets get info. about weather at the airports
weather

# lets get info. about singular flights
flights


# lets look at how these tables connect-:
# flights -> planes on tailnumber
# flights -> airlines through carrier
# flights -> airports through origin AND dest
# flights -> weather via origin, year/month/day/hour


#################################################################################################################
# Keys- unique identifiers per observation and primary key uniquly identifiers an observation in it's own table
################################################################################################################

# one way to identify a primary key is below
planes %>%
  count(tailnum) %>%
  filter(n>1)
# this indicates that the tailnum is unique

# another e.g.
planes %>%
  count(model) %>%
  filter(n>1)
 

############################
# mutate join
###########################

flights2 <- flights %>%
  select(year:day, hour, origin, dest, tailnum, carrier)
flights2


flights2 %>%
  select(-origin, -dest) %>%
  left_join(airlines, by = 'carrier')
# in above we have added the airline name to our data frame 

# other types of joins
# Inner joins (inner_joins) matches a pair of observation when their key is equal
# Outer joins (outer_joins) keeos observation that appear in at least one table

