### Practical 5

```R
# Histogram
hist(mtcars$mpg,
     main = "Histogram of Mileage (mpg)",
     xlab = "Miles per gallon",
     ylab = "Number of cars",
     col = "skyblue",
     border = "black")

# Boxplot / whisker plot (single and grouped)
boxplot(mtcars$mpg,
        main = "Boxplot of Mileage (mpg)",
        ylab = "Miles per gallon",
        col = "orange")

boxplot(mpg ~ cyl, data = mtcars,
        main = "Mileage by Number of Cylinders",
        xlab = "Number of cylinders",
        ylab = "Miles per gallon",
        col = c("lightgreen", "lightblue", "pink"))

# Bar charts (vertical, horizontal, grouped)
cyl_count <- table(mtcars$cyl)
print(cyl_count)

barplot(cyl_count,
        main = "Number of Cars by Cylinders",
        xlab = "Number of cylinders",
        ylab = "Number of cars",
        col = c("gold", "tomato", "steelblue"))

barplot(cyl_count, horiz = TRUE,
        main = "Number of Cars by Cylinders (Horizontal)",
        xlab = "Number of cars",
        ylab = "Cylinders",
        col = "darkseagreen")

barplot(table(mtcars$gear, mtcars$cyl),
        beside = TRUE,
        main = "Cylinders and Gears",
        xlab = "Number of cylinders",
        ylab = "Number of cars",
        col = c("grey80", "grey55", "grey30"),
        legend.text = TRUE)

# Line graph
month <- 1:6
sales <- c(120, 150, 170, 160, 190, 210)
profit <- c(20, 35, 50, 40, 60, 75)

plot(month, sales,
     type = "o", col = "blue", pch = 16, lwd = 2,
     ylim = c(0, 220),
     main = "Monthly Sales and Profit",
     xlab = "Month", ylab = "Amount (in thousands)")

lines(month, profit, type = "o", col = "red", pch = 17, lwd = 2)

legend("topleft", legend = c("Sales", "Profit"),
        col = c("blue", "red"), pch = c(16, 17), lty = 1)

# Scatterplot with regression line and correlation
plot(mtcars$wt, mtcars$mpg,
     main = "Weight vs Mileage",
     xlab = "Weight (1000 lbs)",
     ylab = "Miles per gallon",
     pch = 19, col = "darkgreen") 
abline(lm(mpg ~ wt, data = mtcars), col = "red", lwd = 2)
cor(mtcars$wt, mtcars$mpg)

# Grouped scatterplot
plot(iris$Sepal.Length, iris$Petal.Length,
     main = "Sepal Length vs Petal Length",
     xlab = "Sepal length (cm)",
     ylab = "Petal length (cm)",
     pch = 19, col = iris$Species)
legend("topleft", legend = levels(iris$Species), col = 1:3, pch = 19)

# Pie chart
t <- table(mtcars$cyl)
pct <- round(100 * t / sum(t), 1)
lbl <- paste(names(t), "cylinders:", pct, "%")
print(pct)
print(lbl)

pie(t, labels = lbl,
    col = c("gold", "tomato", "steelblue"),
    main = "Share of Cars by Number of Cylinders")
