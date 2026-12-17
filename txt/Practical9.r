### Practical 9

```R
# Data exploration and scatterplot
data(cars)
head(cars)
dim(cars)
summary(cars)
colSums(is.na(cars))
cor(cars$speed, cars$dist)

plot(cars$speed, cars$dist,
     main = "Speed vs Stopping Distance",
     xlab = "Speed (mph)", ylab = "Stopping distance (ft)",
     pch = 19, col = "steelblue")

# Fit linear regression model and plot regression line with residuals
model <- lm(dist ~ speed, data = cars)
print(model)
summary(model)
coef(model)

slope <- cov(cars$speed, cars$dist) / var(cars$speed)
intercept <- mean(cars$dist) - slope * mean(cars$speed)
slope
intercept
cor(cars$speed, cars$dist)^2

plot(cars$speed, cars$dist,
     main = "Regression Line and Residuals",
     xlab = "Speed (mph)", ylab = "Stopping distance (ft)",
     pch = 19, col = "steelblue")
abline(model, col = "red", lwd = 3)
segments(cars$speed, cars$dist, cars$speed, fitted(model), col = "gray")

# Residual analysis
res <- residuals(model)
fit <- fitted(model)

plot(fit, res,
     main = "Residuals vs Fitted Values",
     xlab = "Fitted values", ylab = "Residuals",
     pch = 19, col = "darkgreen")
abline(h = 0, col = "red", lwd = 2)

hist(res, col = "lightblue", border = "white",
     main = "Histogram of Residuals", xlab = "Residuals")

qqnorm(res, main = "Normal Q-Q Plot of Residuals")
qqline(res, col = "red", lwd = 2)

mean(res)

# 2x2 diagnostic plots
par(mfrow = c(2, 2))
plot(model)
par(mfrow = c(1, 1))

# Predictions and confidence / prediction intervals
new_data <- data.frame(speed = c(10, 15, 20))
predict(model, new_data)

new_speed <- data.frame(speed = seq(4, 25, by = 0.5))
conf <- predict(model, new_speed, interval = "confidence")
pred <- predict(model, new_speed, interval = "prediction")

plot(cars$speed, cars$dist,
     ylim = range(pred),
     main = "Regression Line with Confidence and Prediction Intervals",
     xlab = "Speed (mph)", ylab = "Stopping distance (ft)",
     pch = 19, col = "steelblue")
lines(new_speed$speed, conf[, "fit"], col = "red", lwd = 2)
lines(new_speed$speed, conf[, "lwr"], col = "blue", lty = 2, lwd = 2)
lines(new_speed$speed, conf[, "upr"], col = "blue", lty = 2, lwd = 2)
lines(new_speed$speed, pred[, "lwr"], col = "darkgreen", lty = 3, lwd = 2)
lines(new_speed$speed, pred[, "upr"], col = "darkgreen", lty = 3, lwd = 2)
legend("topleft",
        legend = c("Fitted line", "95% confidence", "95% prediction"),
        col = c("red", "blue", "darkgreen"), lty = c(1, 2, 3), lwd = 2) 

# Regression plot using ggplot2
install.packages("ggplot2")
library(ggplot2)

ggplot(cars, aes(x = speed, y = dist)) +
  geom_point(colour = "steelblue", size = 2) +
  geom_smooth(method = "lm", se = TRUE, colour = "red", fill = "pink") +
  labs(title = "Linear Regression of Stopping Distance on Speed",
       x = "Speed (mph)", y = "Stopping distance (ft)") +
  theme_minimal()

# Second dataset: women
data(women)
head(women)
model2 <- lm(weight ~ height, data = women)
summary(model2)

par(mfrow = c(1, 2))
plot(women$height, women$weight, pch = 19, col = "purple",
     main = "Height vs Weight", xlab = "Height (in)", ylab = "Weight (lb)")
abline(model2, col = "red", lwd = 2)
plot(fitted(model2), residuals(model2), pch = 19, col = "darkorange",
     main = "Residuals vs Fitted", xlab = "Fitted values", ylab = "Residuals")
abline(h = 0, col = "red", lwd = 2)
par(mfrow = c(1, 1))

predict(model2, data.frame(height = c(60, 65, 70)))
