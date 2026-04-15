#DATA STRUCTURE(array,matrix,list)

#array function #in row and column
months <- array(c("Jan", "Feb", "Mar", "Apr", "May", "June", "Jul", "Aug", "Sept", "Oct", "Nov", "Dec"), dim=(c(3,4)))
months

#list function
months1 <- array(c("Jan", "Feb", "Mar", "Apr", "May", "June", "Jul", "Aug", "Sept", "Oct", "Nov", "Dec")
months1
months[2,3]
months1[2,3]

#matrix
months2 <-matrix(data=c("Jan", "Feb", "Mar", "Apr", "May", "June", "Jul", "Aug", "Sept", "Oct", "Nov", "Dec"), nrow = 3, ncol = 4)
months2

#matrix in a 3D array
array3d <-array(c(2,4,5,6,8,10,12,14,16,18,20,22,24,26,28,30,32,34), dim = c(3,3,2)) #number of elements must be in multiple of what we are giving in dim i.e. 3*3*2=18 elements
array3d
array3d[2,3,1]
array3d[2, ,]
array3d[2, ,1]