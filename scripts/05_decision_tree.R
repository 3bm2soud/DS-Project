## Decision Tree ##
#---------------------#


# show 300000 instead of 3e+05 (example)
options(scipen = 999) 

# load cleaned data
if (exists("df_clean")) {
  tree_data <- df_clean
} else {
  tree_data <- read.csv("https://raw.githubusercontent.com/3bm2soud/DS-Project/refs/heads/main/dataCleaned.csv")
}



# 1. Checking & Loading Packages  ------------------------------
if("rpart" %in% rownames(installed.packages()))
{
  print("-rpart- package installed")
}else{
  print("-rpart- package will be installed")
  install.packages("rpart")
}

if("rpart.plot" %in% rownames(installed.packages()))
{
  print("-rpart.plot- package installed")
}else{
  print("-rpart.plot- package will be installed")
  install.packages("rpart.plot")
}

library(rpart)
library(rpart.plot)




# 2. Create Price_Class (Low / Medium / High) ----------------------------

#Stored the values of the price column in a variable
#So we can call the function of the plot after removing the column later
original_prices<-tree_data$Price

#price distribution histogram 
hist(original_prices, breaks = 200, xlim =c(0,2000000) ,
     col = "lightblue", border = "white",
     main = "House Prices distributions",
     xlab = "Price", ylab = "Number of Houses")

#Range has most of houses
house_price_distribution<-function(){
  hist(original_prices, breaks = 200, xlim =c(0,2000000) ,
       col = "lightblue", border = "white",
       main = "Range has most of houses",
       xlab = "Price", ylab = "Number of Houses")
  abline(v = c(100000, 1050000), col = "red", lwd = 2, lty = 2)
}
#The two ranges of two cutoffs
house_price_1stCutoff<-function(){
  hist(original_prices, breaks = 200, xlim =c(0,2000000) ,
       col = "lightblue", border = "white",
       main = "The two ranges of two cutoffs
     (250k < cutoff 1 <= 450k)
     (650k <= cutoff 2 <= 850K)",
       xlab = "Price", ylab = "Number of Houses")
  abline(v = c(50000, 1100000), col = "red", lwd = 2, lty = 2)
  abline(v = c(350000, 750000), col = "green", lwd = 20, lty = 1)
}

#Final two cutoffs (chosen best one from csv file [row number 37])
house_price_final_cutoff<-function(){
  hist(original_prices, breaks = 200, xlim =c(0,2000000) ,
       col = "lightblue", border = "white",
       main = "Final two cutoffs
     (cutoff 1 = 325k)
     (cutoff 2 = 850K)",
       xlab = "Price", ylab = "Number of Houses")
  abline(v = c(325000,850000), col = "green", lwd = 2, lty = 1)
}

# Cutoffs: Low  = up to 325,000
#          Medium = 325,000 to 850,000
#          High = above 850,000
# Why? The histogram shows most houses are between 300,000 and 700,000,
# so this is the "Medium" (typical) range. Cheaper houses are Low and
# more expensive houses are High.
tree_data$Price_Class <- cut(tree_data$Price , breaks = c(-Inf, 325000, 850000, Inf), labels = c("Low", "Medium", "High"))
print(table(tree_data$Price_Class))
cat("\n")


# number of houses in each class
house_classes<-function(){
  barplot(table(tree_data$Price_Class),
          col = c("lightgreen", "orange", "tomato"),
          main = "Number of Houses in Each Price Class",
          xlab = "Price Class", ylab = "Number of Houses")
}



# 3. Remove Price from tree_data ------------------------
tree_data$Price <- NULL



# 4. Split into train (80%) and test (20%) -------------------------------
set.seed(123)
train_rows <- sample(1:nrow(tree_data), 0.8 * nrow(tree_data))
train <- tree_data[train_rows, ]
test  <- tree_data[-train_rows, ]



# 5. Build and show the tree ---------------------------------------------
tree <- rpart(Price_Class ~ ., data = train, method = "class")

dicision_tree<-function(){
  rpart.plot(tree , extra = 104 , box.palette = list("Greens", "Oranges", "Reds") ,   # Low, Medium, High
             main = "Decision Tree for Price Class",nn=TRUE)
}


# 6. Test the tree -------------------------------------------------------
pred <- predict(tree, test, type = "class")

# Confusion matrix (rows = real class, columns = predicted class)
conf_matrix <- table(Actual = test$Price_Class, Predicted = pred)
print(conf_matrix)


# Accuracy
accuracy <- sum(diag(conf_matrix)) / sum(conf_matrix)
cat("\nTest accuracy:", round(accuracy * 100, 1), "%\n")
# Baseline: accuracy if we always guess the biggest class
baseline <- max(table(test$Price_Class)) / nrow(test)
cat("Baseline accuracy:", round(baseline * 100, 1), "%\n")

# Percent of each real class that was predicted correctly
recall <- diag(conf_matrix) / rowSums(conf_matrix)
cat("\nCorrect predictions per class:\n")
print(round(recall * 100, 1))
cat("\n")


# 7. Which variables matter most? ----------------------------------------
importance <- sort(tree$variable.importance, decreasing = TRUE)
print(round(importance))

variable_importance_plot<-function(){
  par(mar = c(5, 9, 4, 2))
  barplot(rev(importance), horiz = TRUE, las = 1, col = "steelblue",
          main = "Variable Importance", xlab = "Importance")
}
par(mar = c(5, 4, 4, 2))   # reset margins

#Calling functions to present plots
house_price_distribution()
house_price_1stCutoff()
house_price_final_cutoff()
house_classes()
dicision_tree()
variable_importance_plot()