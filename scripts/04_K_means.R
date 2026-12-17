# K-Means Clustering

# Input: Cleaned dataset from GitHub
url <- "https://raw.githubusercontent.com/3bm2soud/DS-Project/refs/heads/main/dataCleaned.csv"
df_clean <- read.csv(url)
# Output: km, df_clustered and cluster plots


# Select variables for clustering
vars <- c("Price", "Bedrooms", "Bathrooms",
          "Living_Area", "Condition", "Land_Area",
          "Floors", "Year_Built")

#Check the important variables that influence Price
round(cor(df_clean[,vars])) [,"Price"]

# Remove unnecessary Values based on the value importance
vars <- vars[-c(2,5,6,7,8)]

# Remove rows with missing values
df_kmeans <- na.omit(df_clean[, vars])

# Scale the selected variables
x <- scale(df_kmeans[, vars])

# Apply K-Means with 3 clusters

# We chose K = 3 to use the same number of groups
# as the three price categories in our Decision Tree:
# Low, Medium, and High.

# We selected Price, Bathrooms, and Living_Area
# based on the correlation analysis and the important variables identified in the Decision Tree.

set.seed(42)
km <- kmeans(x, centers = 3, nstart = 25)

# Display results
print(km$cluster)
print(km$size)
print(km$centers)

#added this data frame to Use it in the insights card in the GUI
insights_kmeans <- data.frame(
  Cluster = paste("Cluster", 1:3),
  Houses = km$size,
  km$centers
)
colnames(insights_kmeans) <- c(
  "Cluster",
  "Number of Houses",
  "Price Center",
  "Bathrooms Center",
  "Living Area Center"
)

# Add cluster labels to the cleaned data
df_clustered <- df_kmeans
df_clustered$Cluster <- km$cluster

# Visualize clusters using a 3D scatter plot
library(plotly)

kmeans_3dPlot<-function(){
  plot_ly(
    data = df_clustered,
    x = ~Price,
    y = ~Bathrooms,
    z = ~Living_Area,
    color = ~factor(Cluster),
    type = "scatter3d",
    mode = "markers"
  )
}

# Practical Applications:
# These groups can help real estate companies understand different types of properties,
# target suitable customers, and make better pricing decisions.

#Calling functions to present plots
kmeans_3dPlot() 
insights_kmeans