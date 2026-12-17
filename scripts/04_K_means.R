# K-Means Clustering

# Input: df_clean (from 02_data_cleaning.R)
# Output: km, df_clustered and cluster plots

# Load cleaned data
url <- "https://raw.githubusercontent.com/3bm2soud/DS-Project/refs/heads/main/dataCleaned.csv"
df_clean <- read.csv(url)

# Select variables for clustering (excluding Price)
vars <- c("Bedrooms", "Bathrooms", "Living_Area",
          "Condition", "Land_Area", "Floors", "Year_Built")

# Remove rows with missing values
df_kmeans <- na.omit(df_clean[, c(vars, "Price")])

# Scale the selected variables
x <- scale(df_kmeans[, vars])

# Find the suitable number of clusters
set.seed(42)

wss <- sapply(1:8, function(k)
  kmeans(x, centers = k, nstart = 25)$tot.withinss)

plot(1:8, wss, type = "b",
     xlab = "K",
     ylab = "Total Within-Cluster Sum of Squares",
     main = "Elbow Method")

# Apply K-Means with 3 clusters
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
     xlab = "Living Area",
     ylab = "Price",
     main = "House Clusters (K = 3)")

legend("topleft",
       legend = paste("Cluster", 1:3),
       col = 1:3, pch = 20)