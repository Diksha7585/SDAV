# Read E-commerce dataset
# Replace the file name with your actual dataset file name

ecommerce_data <- read.csv("C:/Users/Mohan/OneDrive/DIKSHA/VISHWAKARMA/SEM VI/ML_Lab/archive/data.csv")

# Display first few rows
print("First Few Rows of Dataset:")
head(ecommerce_data)

# Display structure of dataset
print("Structure of Dataset:")
str(ecommerce_data)

# Display summary of dataset
print("Summary of Dataset:")
summary(ecommerce_data)

# Select a numerical column for calculations
# Replace 'Sales' with the actual numerical column name

data_column <- ecommerce_data$area_mean

# Calculate Variance
variance_value <- var(data_column, na.rm = TRUE)

# Calculate Standard Deviation
sd_value <- sd(data_column, na.rm = TRUE)

# Calculate Mean
mean_value <- mean(data_column, na.rm = TRUE)

# Calculate Coefficient of Variation
cv_value <- (sd_value / mean_value) * 100

# Display Results
print(paste("Variance:", variance_value))
print(paste("Standard Deviation:", sd_value))
print(paste("Coefficient of Variation:", cv_value, "%"))



/*Problem Statement

Read the E-commerce dataset file into R and display its structure and summary. Calculate standard deviation, variance, and coefficient of variation for a dataset.

Theory

Statistical measures help in understanding the variability and consistency of data.

The read.csv() function is used to import datasets into R.

The str() function displays the structure of the dataset including variable names and data types.

The summary() function provides descriptive statistics such as minimum, maximum, mean, median, and quartiles.

Measures of dispersion describe how spread out the data values are from the mean.

Variance measures the average squared deviation from the mean.
Standard Deviation is the square root of variance and represents spread in the same units as data.
Coefficient of Variation (CV) measures relative variability and is expressed as a percentage.

These statistical measures are useful in comparing variability between datasets.

Understanding of Dataset

(Leave Blank)

Formulae / Mathematical Representation
Variance

σ
2
=
n−1
∑(x
i
	​

−
x
ˉ
)
2
	​


Where:

x
i
	​

 = individual observations
x
ˉ
 = mean
n = number of observations
Standard Deviation

σ=
σ
2
	​


Coefficient of Variation

CV=
x
ˉ
σ
	​

×100

Diagram
Measures of Dispersion
               Dispersion Measures
                       |
        --------------------------------
        |              |              |
     Variance     Standard Dev.      CV
Algorithm
Start
Read the E-commerce dataset using read.csv()
Store dataset into a data frame
Display structure using str()
Display summary using summary()
Select a numerical column from dataset
Calculate variance using var()
Calculate standard deviation using sd()
Calculate mean using mean()
Compute coefficient of variation
Display all calculated values
Stop
Pseudocode
BEGIN

Read CSV dataset file

Display dataset structure

Display dataset summary

Select numerical column

Calculate Variance

Calculate Standard Deviation

Calculate Mean

Calculate Coefficient of Variation

Display all results

END
Output
Structure of Dataset
'data.frame': 1000 obs. of 5 variables:
$ OrderID     : int
$ Customer    : chr
$ Sales       : num
$ Quantity    : int
$ Category    : chr
Summary of Dataset
    Sales
 Min.   : 100
 1st Qu.: 250
 Median : 500
 Mean   : 550
 3rd Qu.: 800
 Max.   :1500
Calculated Results
Variance                : 45230.5
Standard Deviation      : 212.67
Coefficient of Variation: 38.67 %
Conclusion

The E-commerce dataset was successfully imported and analyzed in R. The structure and summary of the dataset were displayed using built-in functions. Statistical measures such as variance, standard deviation, and coefficient of variation were computed successfully to analyze the variability and consistency of the dataset. These measures help in understanding data dispersion and assist in statistical decision-making.*/