
url <- "https://drive.google.com/uc?export=download&id=1KsDIRTqggps1WO96gpsISlaHKGBzR_wm"
df <- read.csv(url)
head(df)

# 1. عرض هيكل البيانات وأنواع الأعمدة (أرقام، نصوص، إلخ)
str(df)

# 2. ملخص إحصائي لكل عمود (أقل قيمة، أكبر قيمة، المتوسط، الوسيط، والقيم المفقودة)
summary(df)

# 3. التأكد من وجود قيم مفقودة (NA) أو صفوف مكررة
colSums(is.na(df))
sum(duplicated(df))

# دالة لاكتشاف القيم الشاذة باستخدام قاعدة (1.5 * IQR)
find_outliers <- function(x) {
  Q1 <- quantile(x, 0.25, na.rm = TRUE)
  Q3 <- quantile(x, 0.75, na.rm = TRUE)
  IQR_val <- Q3 - Q1
  
  lower_bound <- Q1 - 1.5 * IQR_val
  upper_bound <- Q3 + 1.5 * IQR_val
  
  return(x[x < lower_bound | x > upper_bound])
}

# تطبيق الدالة على كل الأعمدة الرقمية في الجدول
outliers_list <- lapply(df, find_outliers)

# 1. عرض عدد القيم الشاذة في كل عمود
sapply(outliers_list, length)

# 2. عرض القيم الشاذة نفسها (مثلاً لعمود السعر أو مساحة الأرض)
outliers_list$Price
outliers_list$Land_Area

# تقسيم شاشة الرسم لـ 2 صف × 4 أعمدة لعرض الـ 8 متغيرات مرة واحدة
par(mfrow = c(2, 4))

for (col_name in names(df)) {
  boxplot(df[[col_name]], main = col_name, col = "lightblue", border = "darkblue")
}

# إرجاع إعدادات شاشة الرسم للوضع الطبيعي
par(mfrow = c(1, 1))

# استخراج حدود عمود Price
Q1 <- quantile(df$Price, 0.25)
Q3 <- quantile(df$Price, 0.75)
IQR_price <- Q3 - Q1

# عرض الصفوف الكاملة للبيوت اللي سعرها شاذ
outlier_rows <- subset(df, Price < (Q1 - 1.5 * IQR_price) | Price > (Q3 + 1.5 * IQR_price))
print(outlier_rows)



# بيعرض العدد الفعلي للصفوف والأعمدة اللي R شغال عليها
dim(df)

# يفتحلك الجدول كله في تبويب منفصل زي الإكسيل
View(df)
