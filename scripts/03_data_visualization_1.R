# Data Visualization - Part 1

# Input: df_clean (from 02_data_cleaning.R)
# Output: Exploratory plots & insights

library(ggplot2)

#import cleaned data
url<- "https://raw.githubusercontent.com/3bm2soud/DS-Project/refs/heads/main/dataCleaned.csv"
df<-read.csv(url)

# Question1:price Distribution----
hist(df$Price,
     breaks=40,
     col="black",
     border="orange",
     main="Distribution of House Price",
     xlab="Price",
     ylab="Number of Houses")

#find the most frequent price rang (the tallest bar in the histogram)
h<-hist(df$ Price, breaks=40,plot=FALSE)
i<-which.max(h$counts)
h$breaks[i]
h$breaks[i+1]
h$counts[i]

#Result:the most frequent price range is 200,000 to 400,000 with 2984 houses.


#Question2:living area vs. price
plot(
  df$Living_Area, df$Price,
  col="blue",
  main="Living Area vs. House Price",
  xlab=("Living Area"),
  ylab=("Price"))

#this is the positive 

#trend:larger properties generally command higher pric