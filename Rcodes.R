# organize project folders
# Data
# Scripts
# results
# create folders
dir.create("data")
dir.create("script")
dir.create("results")

# How R code works
# function(your argument/input)
print("Biotechnology")
gene_expression <- c(2.3, 3.8, 3.9, 5.6, 9.4)

# variable store values
gene_expression
mean_result<-mean(gene_expression)
# basic visualization
plot(gene_expression)
hist(gene_expression)
barplot(gene_expression)
#check basic stats
summary(gene_expression)

# R Data types
# 1 numeric with decimal points positive or negative

y<-24
class(y)
x<-40
class(x)

# 2 integer or whole number

# R classify decimal and whole as numeric
z<- 24L
class(z)
# integer consume less storage
var_1<-c(28.4, 23.7, 2.9)
class(var_1)
# convert numeric to integer
var_2<-as.integer(var_1)
class(var_2)
# convert integer to numeric 
var_3<-as.numeric(var_2)
class(var_3)

# 3 Character/string data
var_4<-c("gene_1","gene_2", "gene_3")
class(var_4)
var_5<-c(gene_1,gene_2, gene_3)
class(var_5)
var_6<-c("3.8","3.9", "4.0")
class(var_6)
mean(var_6)
var_7<-c(3.8,3.9, 4.0)
mean(var_7)

# 4 factor or categorical data
# either written as numeric (2,3) or character (normal,cancer)
disease_status<- c("normal", "cancer", "cancer", "normal", "normal")
class(disease_status)
# convert to factor
disease_status<- as.factor(disease_status)
class(disease_status)
disease_status
disease_status<-factor(disease_status, levels = c("normal", "cancer"))
disease_status

# 5 logical datatype
age<-c(23, 25, 27, 29)
var_8<-age<27
var_8

# import csv file
data<-read.csv(file.choose())
str(data) # check structure of data
# convert height into factor
data$height_fac = as.factor(data$height)
# relevel factors
data$height_fac<-factor(data$height_fac, levels = c("Tall", "Medium", "Short"))
levels(data$height_fac)
# convert gender into factor
data$gender_fac = as.factor(data$gender)
data$gender_fac<-factor(data$gender_fac, levels = c("Male", "Female"))
levels(data$gender_fac)
str(data)
# convert factor into numeric
data$gender_num<-ifelse(data$gender_fac == "Female", 1, 0)
str(data)
# convert again to factor
data$gender_num<-as.factor(data$gender_num)
str(data)

# now save it as csv
write.csv(disease_status, file="results/patient_data.csv")
# save entire workspace
save.image(file="NaveedUlHassan_Class_Ib_Assignment.RData")
# save specific objects
save(gene_expression, disease_status, file="workspace.RData")
# load workspace in R
load("full_workspace.RData")

