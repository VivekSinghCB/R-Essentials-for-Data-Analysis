#CHARTS and GRAPHS

names(iris)
hist(iris$Sepal.Length)
#to increase nu. of bins in the histogram
hist(iris$Sepal.Length, breaks = 25)

#adding some labels
hist(iris$Sepal.Length, breaks = 25, xlab = "Sepal Lenght", main = "Sepal Length Frequency")
plot(iris$Sepal.Length ~ iris$Sepal.Width, xlab = "Sepal Length", ylab = "sepal Width")
library(lattice)

#using lattice dot plot
dotplot(Sepal.Width ~ Sepal.Length|Species, data = iris)

#using lattice dot plot to look at petal length vs width
dotplot(Petal.Length ~ Petal.Width|Species, data = dataset)