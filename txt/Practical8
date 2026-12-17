### Practical 8

```R
# Install and load arules and arulesViz packages
install.packages("arules")
install.packages("arulesViz")
library(arules)
library(arulesViz)

# Small transaction dataset
basket_list <- list(
  c("Bread", "Milk"),
  c("Bread", "Diaper", "Beer", "Eggs"),
  c("Milk", "Diaper", "Beer", "Cola"),
  c("Bread", "Milk", "Diaper", "Beer"),
  c("Bread", "Milk", "Diaper", "Cola")
)
trans <- as(basket_list, "transactions")

inspect(trans)
summary(trans)
itemFrequency(trans, type = "absolute")
itemFrequency(trans)
itemFrequencyPlot(trans, type = "relative", col = "lightblue",
                  main = "Item Frequency (Relative)")

# Frequent itemsets and association rules on small dataset
freq_sets <- apriori(trans, parameter = list(support = 0.5, target = "frequent itemsets"))
inspect(sort(freq_sets, by = "support"))

rules <- apriori(trans, parameter = list(support = 0.5, confidence = 0.7, minlen = 2))
inspect(rules)
inspect(sort(rules, by = "lift"))
inspect(subset(rules, rhs %in% "Beer"))

# Groceries dataset analysis
data("Groceries")
class(Groceries)
summary(Groceries)
inspect(head(Groceries, 3))

itemFrequencyPlot(Groceries, topN = 10, col = "lightblue",
                  main = "Top 10 Frequent Items")

rules <- apriori(Groceries,
                 parameter = list(support = 0.01, confidence = 0.5, minlen = 2))
summary(rules)
inspect(head(rules))

rules_sorted <- sort(rules, by = "lift", decreasing = TRUE)
inspect(head(rules_sorted, 5))

rules_milk <- subset(rules, rhs %in% "whole milk")
length(rules_milk)

# Rule visualizations
plot(rules_sorted, method = "scatter", main = "Scatter Plot of Association Rules")
plot(rules_sorted, method = "graph", main = "Graph of Association Rules")
plot(rules_sorted, method = "grouped", main = "Grouped Matrix Plot of Association Rules")

# Lower support threshold test
rules_low <- apriori(Groceries, parameter = list(support = 0.001, confidence = 0.8))
length(rules_low)
