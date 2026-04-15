# L-23 Tidyverse- stringr

##### Detecting matches 

# str_detect - returns a logical vector the same lenghth of i/p

y <- c("apple", "banana", "cat", "dog", "elephant", "fight")
y
str_detect(y, "e")


# how many words ccontains letter 'e'
words
sum(str_detect(words, "e"))


# what proportion words ends with vowel ?
mean(str_detect(words, "[aeiou]$"))
# what proportion words starts with vowel ?
mean(str_detect(words, "^[aeiou]"))


# find the words that don't contain "o" or "u"
no_o <- !str_detect(words, "[ou]")
no_o
  
# lets extract
words[!str_detect(words, "[ou]")]
# we can also use str_count() for how many matches are there in the string
library(stringr)
x <- c("ATTCGTATTCG", "TGCATATGTCA", "ATTGCAGGCGTAT", "TTTTCTCGTA")
counts <- str_count(x, "[GC]")
counts


# couple this with mutate
library(tibble)
df <- tibble(
 word = words,
 i = seq_along(word)
 )
df
#we can change i or word to any name 
df <- tibble(
  vocubulary = words,
  count = seq_along(word)
)
df


library(dplyr)
df %>%
  mutate(
    vowels = str_count(words, "[aeiou]"),
    consonents = str_count(words, "[^aeiou]")
  )
