### Practical 7

```R
# Required library for 2D kernel density estimation
library(MASS)

# Normal distribution functions, empirical rule, curve, histogram, and Q-Q plot
dnorm(0)
pnorm(1.96)
qnorm(0.975)
pnorm(1) - pnorm(-1)
pnorm(2) - pnorm(-2)
pnorm(3) - pnorm(-3)
pnorm(60, mean = 50, sd = 10)
pnorm(60, mean = 50, sd = 10) - pnorm(40, mean = 50, sd = 10)

x <- seq(-4, 4, by = 0.1)
plot(x, dnorm(x), type = "l", col = "blue", lwd = 2,
     main = "Standard Normal Curve", xlab = "x", ylab = "Density")
abline(v = 0, lty = 2)

set.seed(123)
normal_data <- rnorm(1000, mean = 0, sd = 1)
mean(normal_data)
sd(normal_data)
hist(normal_data, freq = FALSE, col = "skyblue", border = "white",
     main = "Histogram of Normal Distribution", xlab = "Value")
lines(density(normal_data), col = "red", lwd = 2)
qqnorm(normal_data)
qqline(normal_data, col = "red")

# Binomial distribution functions, mean, variance, barplot, and histogram
dbinom(5, size = 10, prob = 0.5)
round(dbinom(0:10, size = 10, prob = 0.5), 4)
pbinom(5, size = 10, prob = 0.5)
1 - pbinom(7, size = 10, prob = 0.5)
qbinom(0.5, size = 10, prob = 0.5)
dbinom(3, size = 10, prob = 0.3)
pbinom(3, size = 10, prob = 0.3)

n <- 10
p <- 0.5
n * p
n * p * (1 - p)

barplot(dbinom(0:10, size = 10, prob = 0.5), names.arg = 0:10,
        col = "lightgreen", main = "Binomial Distribution (n = 10, p = 0.5)",
        xlab = "Number of successes", ylab = "Probability")

set.seed(123)
binomial_data <- rbinom(1000, size = 10, prob = 0.5)
mean(binomial_data)
sd(binomial_data)
table(binomial_data)
hist(binomial_data, col = "lightgreen", border = "white",
     main = "Histogram of Binomial Distribution", xlab = "Successes")

# Univariate analysis and Shapiro-Wilk normality test
mpg <- mtcars$mpg
summary(mpg)
mean(mpg)
median(mpg)
sd(mpg)
var(mpg)
range(mpg)
IQR(mpg)

get_mode <- function(v) names(which.max(table(v)))
get_mode(mtcars$cyl)

hist(mpg, freq = FALSE, col = "orange", border = "white",
     main = "Distribution of Mileage", xlab = "Miles per gallon")
lines(density(mpg), col = "blue", lwd = 2)
boxplot(mpg, horizontal = TRUE, col = "lightblue", main = "Boxplot of Mileage")
qqnorm(mpg)
qqline(mpg, col = "red")
shapiro.test(mpg)
 
# Bivariate analysis: scatterplot, correlation, regression, chi-square, and 2D density
plot(mtcars$wt, mtcars$mpg, pch = 16, col = "purple",
     main = "Bivariate Scatter Plot: Weight vs Mileage",
     xlab = "Weight (1000 lbs)", ylab = "Miles per gallon")
cor(mtcars$wt, mtcars$mpg)
cor.test(mtcars$wt, mtcars$mpg)

model <- lm(mpg ~ wt, data = mtcars)
summary(model)
abline(model, col = "red", lwd = 2)

table(mtcars$cyl, mtcars$gear)
chisq.test(table(mtcars$cyl, mtcars$gear))

kde <- kde2d(mtcars$wt, mtcars$mpg, n = 50)
image(kde, main = "Bivariate Density Plot", xlab = "Weight", ylab = "Mileage")
