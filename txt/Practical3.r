### 3. `Practical3.R` — Data Preprocessing Techniques

```R
# Naming and renaming variables
students <- data.frame(
  1:5,
  c("Yug", "Shetty", "Shweta", "Krish", "Raj"),
  c(78, 85, NA, 66, 91),
  c("Male", "Male", "Female", "Male", "Male")
)

names(students) <- c("Roll", "Name", "Marks", "Gender")
print(students)

names(students)[3] <- "Score"
print(names(students))

# Adding new variables
students$Bonus <- students$Score + 5
students$Result <- ifelse(students$Score >= 40, "Pass", "Fail")
print(students)

# Detecting and handling missing data (NA)
is.na(students$Score)
sum(is.na(students))
colSums(is.na(students))

mean(students$Score)
mean(students$Score, na.rm = TRUE)

# Imputing missing values with mean and recomputing derived columns
students$Score[is.na(students$Score)] <- mean(students$Score, na.rm = TRUE)
students$Bonus <- students$Score + 5
students$Result <- ifelse(students$Score >= 40, "Pass", "Fail")
print(students)

# Categorical data: factor, levels, integer codes, frequency table
students$Gender <- factor(students$Gender)
levels(students$Gender)
as.integer(students$Gender)
table(students$Gender)
str(students)

# Ordered factor
grade <- factor(
  c("Low", "High", "Medium", "Low", "High"),
  levels = c("Low", "Medium", "High"),
  ordered = TRUE
)
print(grade)
grade[1] < grade[2]

# Factor levels and counts on iris dataset
data(iris)
levels(iris$Species)
table(iris$Species)

# Data reduction using indexing and subset()
data(mtcars)
dim(mtcars)
mtcars[1:5, c("mpg", "cyl", "hp")]
subset(mtcars, mpg > 25)
subset(mtcars, cyl == 4, select = c(mpg, cyl, hp))

# Subsetting iris data
small_iris <- iris[iris$Species == "setosa", c("Sepal.Length", "Species")]
dim(small_iris)
head(small_iris)
```[cite: 13]

---
