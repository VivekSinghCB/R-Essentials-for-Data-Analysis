#MODELS and FORMULAS


#taking IN-BUILT dataset
dataset <-iris
#gives first 6 rows
head(dataset)
#gives last 6 rows
tail(dataset)
dataset

#total nu. of rows
nrow(dataset)
#total nu. of columns
ncol(dataset)


#simple linear model .... ask ?lm() in console
petals.lm <- lm(formula=Petal.Length ~ Petal.Width, data=dataset)
petals.lm

summary(petals.lm)
