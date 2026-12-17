### Practical 11

```R
# K-Means clustering on small dataset
x <- c(1, 2, 3, 10, 11, 12)

set.seed(1)
km_toy <- kmeans(x, centers = 2, nstart = 10)
print(km_toy)

km_toy$cluster
km_toy$centers
km_toy$size
km_toy$withinss
km_toy$tot.withinss
km_toy$betweenss
km_toy$totss

# K-Means on iris dataset, elbow method, cluster plot, and scaled data
data(iris)
iris_data <- iris[, 1:4]

wss <- sapply(1:10, function(k) {
  set.seed(123)
  kmeans(iris_data, centers = k, nstart = 25)$tot.withinss
})
round(wss, 2)

plot(1:10, wss, type = "b", pch = 19, col = "blue",
     main = "Elbow Method", xlab = "Number of clusters (k)",
     ylab = "Total within-cluster sum of squares")

set.seed(123)
km <- kmeans(iris_data, centers = 3, nstart = 25)
print(km)

km$size
km$centers
km$tot.withinss
km$betweenss / km$totss

table(Cluster = km$cluster, Species = iris$Species)

plot(iris$Petal.Length, iris$Petal.Width,
     col = km$cluster, pch = 19,
     main = "K-Means Clusters (k = 3)",
     xlab = "Petal length (cm)", ylab = "Petal width (cm)")
points(km$centers[, "Petal.Length"], km$centers[, "Petal.Width"],
       pch = 8, cex = 2, lwd = 2)

set.seed(123)
km_scaled <- kmeans(scale(iris_data), centers = 3, nstart = 25)
km_scaled$size

# Hierarchical clustering, dendrogram, and cutree()
y <- c(1, 2, 4, 10, 12, 15)

d_toy <- dist(y)
print(d_toy)

hc_toy <- hclust(d_toy, method = "complete")
hc_toy$merge
hc_toy$height

plot(hc_toy, labels = y, hang = -1,
     main = "Dendrogram (Complete Linkage)", xlab = "Values", ylab = "Height")
rect.hclust(hc_toy, k = 2, border = c("red", "blue"))

cutree(hc_toy, k = 2)
