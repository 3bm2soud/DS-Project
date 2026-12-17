# Data Visualization - Part 2

# Input: df_clean as df (from 02_data_cleaning.R)
url <- "https://raw.githubusercontent.com/3bm2soud/DS-Project/refs/heads/main/dataCleaned.csv"
df <- read.csv(url)
# Output: Relationships & correlation plots


plot_price_bedroom<-function (){
  boxplot(
    df$Price~df$Bedrooms,
    main="Price by No. of Bedrooms",
    col="#8B79C6",
    xlab="Bedrooms",
    ylab="Price",
    outline=FALSE   #hidden outliers
  )
}
#(~)means by
#Result:median houses prices increases from 1:5 as number of bedrooms increases
#and stays nearly flat 5:7 , 8:9 contains few houses but greater prices


plot_price_condition<-function(){
  boxplot(df$Price~df$Condition,
          main="Price by Condition",
          col="#4A90A4",
          xlab="Condition",
          ylab="Price",
          outline=FALSE   #hidden outliers
  )
}
#Result:Median drops in the 2 condition houses prices,from 3:4 nearly flat , increases from 4:5

plot_all<-function(){
  par(
    mfrow=c(4,2),
    pty ="m",
    mar = c(1.9, 4, 1.5, 3.5)
  )
  
  plot(
    x=df$Living_Area,
    y=df$Price,
    main="Living areas VS Price",
    col="#27836ACC",
    xlab = "Living areas"
    ,ylab = "Price")
  
  plot(
    x=df$Land_Area,
    y=df$Price,
    main="Land areas VS Price",
    col="brown",
    xlab = "Land areas",
    ylab = "Price")
  
  plot(x=df$Floors,
       y=df$Price,
       main="Floors VS Price",
       col="#C98262",
       xlab = "Floors",
       ylab = "Price")
  
  plot(x=df$Year_Built,
       y=df$Price,
       main="Year built VS Price",
       col="#315C46",
       xlab = "Year built",
       ylab = "Price")
  
  plot(
    x=df$Condition,
    y=df$Price,
    main="Condition VS Price",
    col="#4A90A4",
    xlab = "Condition",
    ylab = "Price")
  
  plot(
    x=df$Bathrooms,
    y=df$Price,
    main="Bathrooms VS Price",
    col="#C5A451",
    xlab = "Bathrooms",
    ylab = "Price")
  
  plot(
    x=df$Bedrooms,
    y=df$Price,
    main="Bedrooms VS Price",
    col="#8B79C6",
    xlab = "Bedrooms",
    ylab = "Price")
  
}

#Result:living areas,bathrooms have the strongest relationships between houses prices
# these are useful for price predicting

period<- cut(df$Year_Built,
             breaks=c(1899,1928,1956,1998,2020),
             labels=c("1900:1928","1929:1956","1957:1998","1999+")
)

price_construction<-function(){
  
  par(mfrow=c(1, 1)) #to make it as it was
  
  boxplot(
    df$Price~period,
    main="Price by Construction period",
    col="#5B9A91",
    xlab = "Construction period",
    ylab = "Price"
    #outliers needed
  )
}

#Result:median price is slightly higher in 1900:1928 and 1999+  compared to the middle period 
# Construction period has limited effect on price

#Calling functions to present plots
plot_price_bedroom()
plot_price_condition()
plot_all()
price_construction()