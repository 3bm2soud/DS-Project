# Data Cleaning

# Input: df_raw (from 01_data_understanding.R)
# Output: df_clean

# 1. display raw data
df_raw

# 2. remove duplicated
dff=unique(df_raw)
dff

# 3. to make sure duplicated removed
sum(duplicated(dff))

# 4. clear the illogical values
outlier=boxplot(dff$Bedrooms)$out
outlier
dd<- dff[-which(dff$Bedrooms==0),]
dd<- dd[-which(dd$Bedrooms==33),]
dd<- dd[-which(dd$Bathrooms==0),]
dd<- dd[-which(dd$Living_Area>dd$Land_Area),]
nrow(dd)

# 5. check the zeroes values
colSums(dd==0)

# 6. save final cleaned data
df_clean <- dd
df_clean

# Official cleaned dataset is stored on GitHub.
# Other scripts should use this URL to load the cleaned data.
#write.csv(df_clean, "dataCleaned.csv", row.names = FALSE)

url <- "https://raw.githubusercontent.com/3bm2soud/DS-Project/refs/heads/main/dataCleaned.csv"