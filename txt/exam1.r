# 1. Set the working directory (update the path to match your system)
setwd("C:/Users/YourName/Documents/R_Projects")

# 2. Read and print the current working directory
current_wd <- getwd()
print(current_wd)

# 3. Create a 6-row x 4-column table (data frame) with sample data
table_6x4 <- data.frame(
  Name       = c("Aarav", "Diya", "Rohan", "Ananya", "Kabir", "Meera"),
  Department = c("Sales", "Eng", "HR", "Finance", "Eng", "Marketing"),
  Experience = c(2, 5, 3, 7, 1, 4),
  Salary_LPA = c(6.5, 14.0, 7.2, 18.5, 5.8, 10.4)
)

# 4. Print the first 5 rows
print(head(table_6x4, 5))
# Alternative indexing: print(table_6x4[1:5, ])
