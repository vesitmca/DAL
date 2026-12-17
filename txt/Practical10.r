### Practical 10

```R
# Train and test split on iris
data(iris)
test_idx <- seq(5, 150, by = 5)
train_data <- iris[-test_idx, ]
test_data <- iris[test_idx, ]

dim(train_data)
dim(test_data)
table(train_data$Species)
table(test_data$Species)

accuracy <- function(pred, actual) sum(pred == actual) / length(actual)

# Naive Bayes classifier
install.packages("e1071")
library(e1071)

nb_full <- naiveBayes(Species ~ ., data = iris)
print(nb_full)

nb_model <- naiveBayes(Species ~ ., data = train_data)
nb_pred <- predict(nb_model, test_data[, 1:4])
nb_table <- table(Predicted = nb_pred, Actual = test_data$Species)
print(nb_table)
acc_nb <- accuracy(nb_pred, test_data$Species)
print(acc_nb)

full_pred <- predict(nb_full, iris[, 1:4])
table(Predicted = full_pred, Actual = iris$Species)
mean(full_pred == iris$Species)

# K-Nearest Neighbour (KNN) on toy data and normalized iris data
library(class)

toy_train <- data.frame(x = c(1, 2, 1, 6, 7, 6), y = c(1, 1, 2, 5, 7, 6))
toy_class <- factor(c("Red", "Red", "Red", "Blue", "Blue", "Blue"))
toy_test <- data.frame(x = c(2, 6), y = c(2, 5.5))

d <- sqrt((toy_train$x - 2)^2 + (toy_train$y - 2)^2)
round(d, 3)
order(d)[1:3]
toy_class[order(d)[1:3]]
knn(train = toy_train, test = toy_test, cl = toy_class, k = 3)

normalize <- function(x) (x - min(x)) / (max(x) - min(x))
iris_norm <- as.data.frame(lapply(iris[, 1:4], normalize))
summary(iris_norm)

train_x <- iris_norm[-test_idx, ]
test_x <- iris_norm[test_idx, ]
train_labels <- iris$Species[-test_idx]
test_labels <- iris$Species[test_idx]

knn_pred <- knn(train = train_x, test = test_x, cl = train_labels, k = 3)
knn_table <- table(Predicted = knn_pred, Actual = test_labels)
print(knn_table)
acc_knn <- accuracy(knn_pred, test_labels)
print(acc_knn)

for (k in c(1, 3, 5, 7, 9)) {
  p <- knn(train = train_x, test = test_x, cl = train_labels, k = k)
  cat("k =", k, " accuracy =", accuracy(p, test_labels), "\n")
}

# ID3 calculations (Entropy, Information Gain, Split Info, Gain Ratio) on Play Tennis
tennis <- data.frame(
  Outlook = c("Sunny","Sunny","Overcast","Rain","Rain","Rain","Overcast",
               "Sunny","Sunny","Rain","Sunny","Overcast","Overcast","Rain"),
  Temperature = c("Hot","Hot","Hot","Mild","Cool","Cool","Cool",
                   "Mild","Cool","Mild","Mild","Mild","Hot","Mild"),
  Humidity = c("High","High","High","High","Normal","Normal","Normal",
                "High","Normal","Normal","Normal","High","Normal","High"),
  Wind = c("Weak","Strong","Weak","Weak","Weak","Strong","Strong",
            "Weak","Weak","Weak","Strong","Strong","Weak","Strong"),
  Play = c("No","No","Yes","Yes","Yes","No","Yes",
            "No","Yes","Yes","Yes","Yes","Yes","No")
)
print(tennis)
table(tennis$Play)

entropy <- function(y) {
  p <- table(y) / length(y)
  p <- p[p > 0]
  -sum(p * log2(p))
}

info_gain <- function(data, attr, target) {
  w <- table(data[[attr]]) / nrow(data)
  sub <- sapply(names(w), function(v) entropy(data[[target]][data[[attr]] == v]))
  entropy(data[[target]]) - sum(w * sub)
}

split_info <- function(data, attr) {
  w <- table(data[[attr]]) / nrow(data)
  -sum(w * log2(w))
}

attrs <- c("Outlook", "Temperature", "Humidity", "Wind")

entropy(tennis$Play)
gain <- sapply(attrs, function(a) info_gain(tennis, a, "Play"))
round(gain, 3)

sinfo <- sapply(attrs, function(a) split_info(tennis, a))
round(sinfo, 3)
round(gain / sinfo, 3)

sunny <- tennis[tennis$Outlook == "Sunny", ]
round(sapply(c("Temperature", "Humidity", "Wind"), function(a) info_gain(sunny, a, "Play")), 3)

rain <- tennis[tennis$Outlook == "Rain", ]
round(sapply(c("Temperature", "Humidity", "Wind"), function(a) info_gain(rain, a, "Play")), 3)

# Decision tree with rpart (information gain) and C4.5 (J48)
library(rpart)
install.packages("rpart.plot")
library(rpart.plot)

dt_model <- rpart(Species ~ ., data = train_data, method = "class",
                  parms = list(split = "information"))
print(dt_model)
rpart.plot(dt_model, main = "Decision Tree (Information Gain)")

dt_pred <- predict(dt_model, test_data, type = "class")
dt_table <- table(Predicted = dt_pred, Actual = test_data$Species)
print(dt_table)
acc_dt <- accuracy(dt_pred, test_data$Species)
print(acc_dt)

dt_full <- rpart(Species ~ ., data = iris, method = "class",
                 parms = list(split = "information"))
mean(predict(dt_full, iris, type = "class") == iris$Species)

install.packages("RWeka")
library(RWeka)

j48_model <- J48(Species ~ ., data = iris)
print(j48_model)
summary(j48_model)
plot(j48_model)

# Classifier accuracy comparison
results <- c(NaiveBayes = acc_nb, KNN = acc_knn, DecisionTree = acc_dt)
print(round(results, 3))
barplot(results, ylim = c(0, 1), col = c("skyblue", "lightgreen", "orange"),
        main = "Accuracy of Classifiers on the Test Set",
        ylab = "Accuracy")
