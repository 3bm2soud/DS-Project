# Data Understanding

# 1. Load the dataset
url <- "https://drive.google.com/uc?export=download&id=1KsDIRTqggps1WO96gpsISlaHKGBzR_wm"
df_raw <- read.csv(url)

# 2. Check dataset dimensions
print("DATASET DIMENSIONS")
print(dim(df_raw))

# 3. Check column names and data types
print("COLUMN NAMES")
print(names(df_raw))

print("DATA STRUCTURE")
str(df_raw)

# 4. Statistical summary
print("STATISTICAL SUMMARY")
print(summary(df_raw))

# 5. Check missing values (NA)
print("MISSING VALUES (NA)")
total_na <- sum(is.na(df_raw))
print(paste("Total NA:", total_na))

for (column in names(df_raw)) {
  print(paste(column, "NA count:", sum(is.na(df_raw[[column]]))))
}

# 6. Check duplicate rows
print("DUPLICATE ROWS")
duplicate_rows <- which(duplicated(df_raw))
print(duplicate_rows)

# 7. Detect outliers
print("OUTLIER DETECTION")

outlier_counts <- c(
  Price = length(boxplot(df_raw$Price, plot = FALSE)$out),
  Bedrooms = length(boxplot(df_raw$Bedrooms, plot = FALSE)$out),
  Bathrooms = length(boxplot(df_raw$Bathrooms, plot = FALSE)$out),
  Living_Area = length(boxplot(df_raw$Living_Area, plot = FALSE)$out),
  Land_Area = length(boxplot(df_raw$Land_Area, plot = FALSE)$out),
  Floors = length(boxplot(df_raw$Floors, plot = FALSE)$out),
  Condition = length(boxplot(df_raw$Condition, plot = FALSE)$out),
  Year_Built = length(boxplot(df_raw$Year_Built, plot = FALSE)$out)
)

print(outlier_counts)

# 8. Check unusual values
print("UNUSUAL VALUES")

# Check properties with zero bedrooms
zero_bedrooms_rows <- which(df_raw$Bedrooms == 0)
print("Number of Properties with Zero Bedrooms:")
print(length(zero_bedrooms_rows))
print("Row indices with Zero Bedrooms:")
print(zero_bedrooms_rows)

# Check properties with zero bathrooms
zero_bathrooms_rows <- which(df_raw$Bathrooms == 0)
print("Number of Properties with Zero Bathrooms:")
print(length(zero_bathrooms_rows))
print("Row indices with Zero Bathrooms:")
print(zero_bathrooms_rows)

# Check fractional bathroom values
fractional_bathrooms <- df_raw$Bathrooms[
  !is.na(df_raw$Bathrooms) & (df_raw$Bathrooms != as.integer(df_raw$Bathrooms))
]
print("Number of Fractional Bathroom Values:")
print(length(fractional_bathrooms))
print("Distinct Fractional Bathroom Values:")
print(table(fractional_bathrooms))

# Check fractional floor values
fractional_floors <- df_raw$Floors[
  !is.na(df_raw$Floors) & (df_raw$Floors != as.integer(df_raw$Floors))
]
print("Number of Fractional Floor Values:")
print(length(fractional_floors))
print("Distinct Fractional Floor Values:")
print(table(fractional_floors))

# 9. Area Relationship Check
print("AREA RELATIONSHIP CHECK")

living_gt_land_rows <- which(df_raw$Living_Area > df_raw$Land_Area)
print("Number of Properties where Living Area > Land Area:")
print(length(living_gt_land_rows))
print("Row indices where Living Area > Land Area:")
print(living_gt_land_rows)

# 10. Frequency distribution of discrete variables
print("CONDITION DISTRIBUTION")
print(table(df_raw$Condition))

print("FLOORS DISTRIBUTION")
print(table(df_raw$Floors))

print("BEDROOMS DISTRIBUTION")
print(table(df_raw$Bedrooms))

print("BATHROOMS DISTRIBUTION")
print(table(df_raw$Bathrooms))

# 11. Visualize numerical variables using boxplots
par(mfrow = c(2, 4))

for (column in names(df_raw)) {
  boxplot(
    df_raw[[column]],
    main = column,
    col = "lightblue",
    border = "darkblue"
  )
}

par(mfrow = c(1, 1))