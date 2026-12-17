# Data Visualization - Part 1

# Input: df_clean (from 02_data_cleaning.R)
# Output: Exploratory plots & insights

library(ggplot2)

#import cleaned data

url <- "https://raw.githubusercontent.com/3bm2soud/DS-Project/refs/heads/main/dataCleaned.csv"
df <- read.csv(url)

#turns off the scientific notation
options(scipen = 999)

# Question 1: Price distribution
plot_price_distribution<- function() {
  hist(
    df$Price,
    breaks = 200,
    col = "black",
    border = "orange",
    main = "Distribution of House Price",
    xlab = "Price",
    ylab = "Number of Houses"
  )
}

# Most frequent price range
get_price_range <- function() {
  h <- hist(df$Price, breaks = 40, plot = FALSE)
  i <- which.max(h$counts)
  
  data.frame(
    Lower_Bound = h$breaks[i],
    Upper_Bound = h$breaks[i + 1],
    Houses = h$counts[i]
  )
}
#Result:the most frequent price range is 200,000 to 400,000 with 2886 houses.


# Question 2: Living area vs. price
plot_living_area <- function() {
  plot(
    df$Living_Area,
    df$Price,
    col = "#27836ACC",
    main = "Living Area vs. House Price",
    xlab = "Living Area",
    ylab = "Price"
  )
}


price_bathrooms<-function(){
  plot(
    x=df$Bathrooms,
    y=df$Price,
    main="Bathrooms VS Price",
    col="#C5A451",
    xlab = "Bathrooms",
    ylab = "Price")
}
#Calling functions to present plots
plot_price_distribution()
get_price_range()
plot_living_area()
price_bathrooms()