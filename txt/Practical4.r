### Practical 4

```R
# Vector operations
v <- c(10, 20, 30, 40, 50)
print(v)
length(v)

v[2]
v[2:4]
v[-1]
v + 5
v * 2

sum(v)
mean(v)
max(v)
min(v)
rev(v)

sort(c(40, 10, 30, 20))
seq(1, 10, by = 2)
rep(c(1, 2), times = 3)
append(v, 60)

# Named vector
marks <- c(Maths = 80, Science = 75, English = 90)
print(marks)
marks["Science"]

# Matrix operations
m <- matrix(1:6, nrow = 2, ncol = 3)
print(m)
dim(m)
t(m)
m[2, 3]
m[1, ]
m[, 2]

# Matrix arithmetic, determinant, and inverse
a <- matrix(1:4, nrow = 2)
b <- matrix(5:8, nrow = 2)
a + b
a * b
a %*% b
det(a)
solve(a)

# List operations
student <- list(name = "Amit", roll = 101, marks = c(78, 85, 90), passed = TRUE)
print(student)
student$name
student[["marks"]]
student$city <- "Mumbai"
student$roll <- NULL
length(student)
names(student)
str(student)

# Factor operations
gender <- factor(c("Male", "Female", "Female", "Male", "Female"))
print(gender)
levels(gender)
nlevels(gender)
as.integer(gender)
table(gender)
summary(gender)

# Ordered factor
size <- factor(c("Small", "Large", "Medium", "Small"),
               levels = c("Small", "Medium", "Large"), ordered = TRUE)
print(size)
size[1] < size[2]

# Data frame operations
emp <- data.frame(ID = 1:4,
                  Name = c("Yug", "Niraj", "Krish", "Raj"),
                  Dept = c("IT", "HR", "IT", "Finance"),
                  Salary = c(50000, 45000, 60000, 55000))
print(emp)
str(emp)
dim(emp)
mean(emp$Salary)
emp[emp$Dept == "IT", ]
emp$Bonus <- emp$Salary * 0.1
print(emp)
emp[order(emp$Salary), ]
aggregate(Salary ~ Dept, data = emp, FUN = mean)

# Adding row to data frame with rbind()
new_emp <- data.frame(ID = 5, Name = "Neha", Dept = "HR", Salary = 48000, Bonus = 4800)
emp <- rbind(emp, new_emp)
print(emp)
nrow(emp)

# Contingency tables, proportions, and margins
city <- c("Mumbai", "Pune", "Mumbai", "Delhi", "Mumbai", "Pune")
t1 <- table(city)
print(t1)
prop.table(t1)

dept <- c("IT", "HR", "IT", "HR", "IT")
t2 <- table(gender, dept)
print(t2)
addmargins(t2)
