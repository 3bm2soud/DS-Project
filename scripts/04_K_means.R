# K-Means Clustering

# Input: df_clean (from 02_data_cleaning.R)
# Output: kmeans_model, df_clustered (df_clean with Cluster column) & cluster plots

# we need to know the relation between every column and the price so we can choose our variables

vars <- c("Price", "Bedrooms", "Bathrooms", "Living_Area", "Condition", "Land_Area","Floors","Year_Built")

#through knowing how each column change with the relation of the price
round(cor(df[, vars])[, "Price"], 2)#-----> it compare each house value with the it's average

# removing the columns that the relation between it and the price near to 0
vars <- vars[-c(5,6,8)]
x <- scale(df[, vars])
x

#then we want to know where the change slow down so we can choose right number of K
set.seed(42)#--------->  it makes the k means start with the same points every trial

wss <- sapply(1:8, function(k) kmeans(x, k, nstart = 25)$tot.withinss)#--------> it tries k from 1 to 8
# and it saves the total squared distance for each k in the WSS
plot(1:8, wss, type = "b", xlab = "K", ylab = "Total of Squared Distances", main = "Elbow method")

km <-kmeans(x,centers=3 ,nstart=25)
km$cluster
km$size
km$centers

plot(df$Living_Area, df$Price, col = km$cluster, pch = 20,
     xlab = "Living Area", ylab = "Price", main = "House Clusters (K = 3)")
legend("topleft", legend = paste("Cluster", 1:3), col = 1:3, pch = 20)