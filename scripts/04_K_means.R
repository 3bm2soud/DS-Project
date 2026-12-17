library(plotly)
# K-Means Clustering

# Input: Cleaned dataset from GitHub
# Output: km, df_clustered and cluster plots

# Load cleaned data
url <- "https://raw.githubusercontent.com/3bm2soud/DS-Project/refs/heads/main/dataCleaned.csv"
df_clean <- read.csv(url)

# Select variables for clustering
vars <- c("Price", "Bedrooms", "Bathrooms",
          "Living_Area", "Condition", "Land_Area",
          "Floors", "Year_Built")
round(cor(df_clean[,vars])[,"Price"])

# Remove unnecessary Values based on the variable importance
vars <- vars[-c(5,6,8)]

# Remove rows with missing values
df_kmeans <- na.omit(df_clean[, vars])

# Scale the selected variables
x <- scale(df_kmeans[, vars])

# Apply K-Means with 3 clusters

# We chose K = 3 to use the same number of groups
# as the three price categories in our Decision Tree:
# Low, Medium, and High.
# This makes it easier to compare the results of both methods.

set.seed(42)
km <- kmeans(x, centers = 3, nstart = 25)

# Display results
print(km$cluster)
print(km$size)
print(km$centers)

# Add cluster labels to the cleaned data
df_clustered <- df_kmeans
df_clustered$Cluster <- km$cluster

# Visualize clusters using Living Area and Price
plot(df_kmeans$Living_Area, df_kmeans$Price,
     col = km$cluster, pch = 20,
     xlab = "Living Area", ylab = "Price",
     main = "House Clusters (K = 3)")

legend("topleft",
       legend = paste("Cluster", 1:3),
       col = 1:3, pch = 20)

# Practical Applications:
# These groups can help real estate companies
# understand different types of properties,
# target suitable customers, and make better pricing decisions.