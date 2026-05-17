# Read Merchandise Sales dataset

sales_data <- read.csv("Merchandise_Sales.csv")

# Read E-commerce dataset

ecommerce_data <- read.csv("Ecommerce_Dataset.csv")

# Display structure

print("Structure of Merchandise Sales Dataset:")
str(sales_data)

print("Structure of E-commerce Dataset:")
str(ecommerce_data)

# Remove missing values

sales_data <- na.omit(sales_data)
ecommerce_data <- na.omit(ecommerce_data)

# Select numerical columns
# Replace column names with actual numeric columns

sales_column <- sales_data$Sales
ecommerce_column <- ecommerce_data$Revenue

# Perform F-test

f_test_result <- var.test(sales_column,
                          ecommerce_column)

# Display result

print(f_test_result)


/*How to Perform F-Test in R

An F-test is used to compare the variances of two datasets and determine whether they are significantly different.

In this problem:

Dataset 1 → Merchandise Sales
Dataset 2 → E-commerce

The test checks whether both datasets have equal variance.

Step-by-Step Procedure in R
Step 1: Read Both Datasets

Use read.csv() to import datasets.

Step 2: Select Numeric Columns

Choose one numerical column from each dataset.

Example:

Sales
Revenue
Amount
Step 3: Remove Missing Values

Use na.omit().

Step 4: Apply F-Test

Use:

var.test(dataset1, dataset2)
Step 5: Interpret p-value

If p-value < 0.05

Variances are significantly different.

If p-value > 0.05

Variances are equal.


Problem Statement

Perform an F-test to compare variances of two datasets — Merchandise Sales and E-commerce.

Theory

An F-test is a statistical test used to compare the variances of two populations or datasets.

The test determines whether the variability of two datasets differs significantly.

The F-test uses the ratio of two sample variances.

The hypotheses are:

Null Hypothesis (H
0
	​

):

Both variances are equal.

Alternative Hypothesis (H
1
	​

):

Both variances are not equal.

If the p-value is less than the significance level (0.05), the null hypothesis is rejected.

Understanding of Dataset

(Leave Blank)

Formulae / Mathematical Representation
F-Test Statistic

F=
s
2
2
	​

s
1
2
	​

	​


Where:

s
1
2
	​

 = Variance of first dataset
s
2
2
	​

 = Variance of second dataset
Null Hypothesis

H
0
	​

:σ
1
2
	​

=σ
2
2
	​


Alternative Hypothesis

H
1
	​

:σ
1
2
	​


=σ
2
2
	​


Diagram
F-Test Concept
Dataset 1 Variance
         |
         |-----> F-Test -----> Compare Variances
         |
Dataset 2 Variance
Algorithm
Start
Read Merchandise Sales dataset
Read E-commerce dataset
Display dataset structures
Remove missing values
Select numerical columns from both datasets
Apply F-test using var.test()
Display F-statistic and p-value
Interpret result
Stop
Pseudocode
BEGIN

Read Merchandise Sales dataset

Read E-commerce dataset

Display structures

Remove missing values

Select numerical columns

Perform F-test

Display F-statistic and p-value

Interpret result

END
Output
Sample Output
F test to compare two variances

data: sales_column and ecommerce_column

F = 1.245

num df = 49

denom df = 49

p-value = 0.421

alternative hypothesis:
true ratio of variances is not equal to 1
Interpretation

If p-value < 0.05:

Reject the null hypothesis.

The variances are significantly different.

If p-value > 0.05:

Fail to reject the null hypothesis.

The variances are not significantly different.

Conclusion

The F-test was successfully performed on the Merchandise Sales and E-commerce datasets using R. The test compared the variances of the two datasets and determined whether they differed significantly. Based on the p-value obtained, the null hypothesis was accepted or rejected. F-tests are useful for variance comparison and are commonly applied befo*/