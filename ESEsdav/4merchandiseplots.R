# Read Merchandise Sales dataset
# Replace file name with actual dataset file

sales_data <- read.csv("Merchandise_Sales.csv")

# Display first few rows
print("First Few Rows:")
head(sales_data)

# Display structure
print("Structure of Dataset:")
str(sales_data)

# Display summary
print("Summary of Dataset:")
summary(sales_data)

# Select numerical column
# Replace 'Sales' with actual numerical column name

data_column <- sales_data$Sales

# Histogram
hist(data_column,
     main = "Histogram of Merchandise Sales",
     xlab = "Sales",
     col = "lightblue",
     border = "black")

# Box and Whiskers Plot
boxplot(data_column,
        main = "Boxplot of Merchandise Sales",
        ylab = "Sales",
        col = "lightgreen")

# Stem and Leaf Display
print("Stem and Leaf Display:")
stem(data_column)


/*Problem Statement

Using the Merchandise Sales dataset, plot a histogram, box and whiskers plot, and stem and leaf display.

Theory

Data visualization is the graphical representation of data to understand patterns, trends, and distributions.

A histogram is used to display the frequency distribution of continuous numerical data using bars.

A box and whiskers plot (boxplot) represents the spread of data using quartiles, median, minimum, and maximum values. It also helps identify outliers.

A stem and leaf display is a textual method for displaying quantitative data while preserving the original data values.

These visual tools help in understanding the distribution and variability of the dataset.

Understanding of Dataset

(Leave Blank)

Formulae / Mathematical Representation
Histogram Frequency Distribution

Frequency=Number of observations in each class interval

Median in Boxplot

Median=Q
2
	​


Where:

Q
2
	​

 represents the second quartile
Interquartile Range

IQR=Q
3
	​

−Q
1
	​


Where:

Q
1
	​

 = First Quartile
Q
3
	​

 = Third Quartile
Diagram
Histogram
Frequency
   ^
   |        ███
   |    ████████
   | █████████████
   +------------------> Sales
Box and Whiskers Plot
|-----|====|-----|
Min   Q1  Median  Q3   Max
Stem and Leaf
Stem | Leaf
12   | 1 3 5
13   | 0 2 4
Algorithm
Start
Read Merchandise Sales dataset using read.csv()
Store dataset into a data frame
Display dataset structure and summary
Select numerical column from dataset
Plot histogram using hist()
Plot box and whiskers plot using boxplot()
Generate stem and leaf display using stem()
Display all outputs
Stop
Pseudocode
BEGIN

Read Merchandise Sales dataset

Display dataset structure

Display dataset summary

Select numerical column

Plot Histogram

Plot Boxplot

Generate Stem and Leaf display

Display all plots and output

END
Output
Histogram

A histogram displaying the frequency distribution of merchandise sales is generated successfully.

Box and Whiskers Plot

A boxplot showing minimum, quartiles, median, maximum values, and outliers is generated successfully.

Stem and Leaf Display
Stem-and-leaf plot generated successfully for the sales data.
Conclusion

The Merchandise Sales dataset was successfully visualized using graphical techniques in R. Histogram, box and whiskers plot, and stem and leaf display were generated successfully to study the distribution, spread, and pattern of the sales data. These visualization techniques help in understanding data behavior and identifying trends or outliers effectively.*/