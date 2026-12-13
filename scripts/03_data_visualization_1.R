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

#trend:larger properties generally command higher price


#Data visualization2

boxplot(
  df$Price~df$Bedrooms,
  main="Price by No. of Bedrooms",
  col="green",
  xlab="Bedrooms",
  ylab="Price",
  outline=FALSE   #hidden outliers
)
#(~)means by
#Result:median houses prices increases from 1:5 as number of bedrooms increases
#and stays nearly flat 5:7 , 8:9 contains few houses but greater prices


boxplot(df$Price~df$Condition,
        main="Price by Condition",
        col="red",
        xlab="Condition",
        ylab="Price",
        outline=FALSE   #hidden outliers
)
#Result:Median drops in the 2 condition houses prices,from 3:4 nearly flat , increases from 4:5

par(mfrow=c(3,3))
plot(x=df$Living_Area,y=df$Price,main="Living areas VS Price",col="black",xlab = "Living areas",ylab = "Price")
plot(x=df$Land_Area,y=df$Price,main="Land areas VS Price",col="brown",xlab = "Land areas",ylab = "Price")
plot(x=df$Floors,y=df$Price,main="Floors VS Price",col="red",xlab = "Floors",ylab = "Price")
plot(x=df$Year_Built,y=df$Price,main="Year built VS Price",col="green",xlab = "Year built",ylab = "Price")
plot(x=df$Condition,y=df$Price,main="Condition VS Price",col="grey",xlab = "Condition",ylab = "Price")
plot(x=df$Bathrooms,y=df$Price,main="Bathrooms VS Price",col="yellow",xlab = "Bathrooms",ylab = "Price")
plot(x=df$Bedrooms,y=df$Price,main="Bedrooms VS Price",col="orange",xlab = "Bedrooms",ylab = "Price")
par(mfrow=c(1, 1)) #to make it as it was

#Result:living areas,bathrooms have the strongest relationships between houses prices
# these are useful for price predicting

period<- cut(df$Year_Built,
        breaks=c(1899,1928,1956,1998,2020),
        labels=c("1900:1928","1929:1956","1957:1998","1999+")
)
  
boxplot(
  df$Price~period,
  main="Price by Construction period",
  col="purple",
  xlab = "Construction period",
  ylab = "Price"
  #outliers needed
)
#Result:median price is slightly higher in 1900:1928 and 1999+  compared to the middle period 
# Construction period has limited effect on price




