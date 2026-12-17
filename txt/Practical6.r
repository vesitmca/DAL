### Practical 6

```R
# EDA: inspection, summary, missing check, spread, and outliers
data(iris)
dim(iris)
head(iris)
str(iris)
summary(iris)
colSums(is.na(iris))
table(iris$Species)
sd(iris$Sepal.Length)
var(iris$Sepal.Length)
boxplot.stats(iris$Sepal.Width)$out

# Correlation coefficients (Pearson, Spearman, Kendall) and correlation matrix
cor(iris$Sepal.Length, iris$Petal.Length)
cor(iris$Sepal.Length, iris$Sepal.Width)
cor(iris$Sepal.Length, iris$Petal.Length, method = "spearman")
cor(iris$Sepal.Length, iris$Petal.Length, method = "kendall")

cor_matrix <- cor(iris[, 1:4])
print(round(cor_matrix, 2))

# Scatterplot with regression line and correlation text
plot(iris$Petal.Length, iris$Petal.Width,
     main = "Petal Length vs Petal Width",
     xlab = "Petal length (cm)", ylab = "Petal width (cm)",
     pch = 19, col = "lightblue")
abline(lm(Petal.Width ~ Petal.Length, data = iris), col = "red", lwd = 3)
r <- round(cor(iris$Petal.Length, iris$Petal.Width), 2)
text(x = 2, y = 2.2, labels = paste("Correlation:", r))

# Pair plots
data <- iris[, 1:4]

pairs(data)

pairs(data, col = iris$Species, pch = 19,
      main = "Iris dataset - pair plot by species")

panel.cor <- function(x, y) {
  usr <- par("usr")
  on.exit(par(usr = usr))
  par(usr = c(0, 1, 0, 1))
  r <- cor(x, y)
  text(0.5, 0.5, round(r, 2), cex = 1 + abs(r))
}
pairs(data, upper.panel = panel.cor, lower.panel = panel.smooth,
      main = "Correlation coefficients and smoothed lines")

# Correlograms using corrplot
install.packages("corrplot")
library(corrplot)

corrplot(cor_matrix, method = "circle")
corrplot(cor_matrix, method = "number")
corrplot(cor_matrix, method = "color", type = "upper",
         addCoef.col = "black", tl.col = "black")

mt_cor <- cor(mtcars[, c("mpg", "disp", "hp", "wt")])
print(round(mt_cor, 2))
corrplot(mt_cor, method = "circle")

# Heatmap of correlation matrix
heatmap(cor_matrix, symm = TRUE, main = "Heatmap of Iris Correlations")
