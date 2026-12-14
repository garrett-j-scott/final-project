# scottg-final_project.R
# STA 145 Final Project. Activity 3.1: Upload your Data into R

# Step 3 load the tidyverse
library(readr)

# Step 4: set the working directory and load the data
setwd("/courses/STA145/scottg3")
data <- read_delim("data.csv")

# Step 5: run the three checks
dim(data)
names(data)
summary(data)



# Descriptive Statistics
mean(data$hurricanes, na.rm = TRUE)
sd(data$hurricanes, na.rm = TRUE)
min(data$hurricanes, na.rm = TRUE)
max(data$hurricanes, na.rm = TRUE)

mean(data$hurricane_damage_cost, na.rm = TRUE)
sd(data$hurricane_damage_cost, na.rm = TRUE)
min(data$hurricane_damage_cost, na.rm = TRUE)
max(data$hurricane_damage_cost, na.rm = TRUE)
# Check complete cases
sum(complete.cases(data$hurricanes, data$hurricane_damage_cost))

# Linear regression
linear_relationship <- lm(hurricane_damage_cost ~ hurricanes, data = data)
summary(linear_relationship)

# Scatter plot 
plot(data$hurricanes, data$hurricane_damage_cost,
     xlab = "Number of Hurricanes",
     ylab = "Hurricane Damage Cost",
     main = "Hurricane Damage Cost vs. Number of Hurricanes")

# Regression line
abline(linear_relationship, col = "red")

# Residual plot
hist(linear_relationship$residuals)
plot(linear_relationship$fitted.values, linear_relationship$residuals,
     xlab = "Fitted Values",
     ylab = "Residuals",
     main = "Residual Plot")
abline(h = 0, col = "red")

# Spearman correlation to account for skewed damage costs and outliers
cor.test(data$hurricanes, data$hurricane_damage_cost,
         method = "spearman",
         use = "complete.obs")
