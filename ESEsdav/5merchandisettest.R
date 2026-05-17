# Read Merchandise Sales dataset
# Replace file name with actual dataset file

sales_data <- read.csv("Merchandise_Sales.csv")

# Display structure
print("Structure of Dataset:")
str(sales_data)

# Display summary
print("Summary of Dataset:")
summary(sales_data)

# Select numerical column
# Replace 'Sales' with actual numeric column name

data_column <- sales_data$Sales

# Remove missing values
data_column <- na.omit(data_column)

# Define population mean
# Replace 500 with the given population mean in exam

population_mean <- 500

# Perform One-Sample t-test

t_test_result <- t.test(data_column,
                        mu = population_mean,
                        alternative = "two.sided",
                        conf.level = 0.95)

# Display result
print(t_test_result)


/*Perform a one-sample t-test on the Merchandise Sales dataset to check whether the sample mean differs significantly from the population mean.

Theory
A one-sample t-test is a statistical hypothesis test used to determine whether the mean of a sample differs significantly from a known or hypothesized population mean.
The test compares the sample mean with the population mean while considering sample variability and sample size.
The hypotheses are:


Null Hypothesis (H0H_0H0​):
The sample mean is equal to the population mean.


Alternative Hypothesis (H1H_1H1​):
The sample mean is not equal to the population mean.


If the p-value is less than the significance level (usually 0.05), the null hypothesis is rejected.

Understanding of Dataset
(Leave Blank)

Formulae / Mathematical Representation
One-Sample t-Test Statistic
t=xˉ−μs/nt = \frac{\bar{x}-\mu}{s/\sqrt{n}}t=s/n​xˉ−μ​
Where:


xˉ\bar{x}xˉ = Sample mean


μ\muμ = Population mean


sss = Sample standard deviation


nnn = Sample size



Hypotheses
Null Hypothesis
H0:μ=μ0H_0 : \mu = \mu_0H0​:μ=μ0​

Alternative Hypothesis
H1:μ≠μ0H_1 : \mu \neq \mu_0H1​:μ=μ0​

Diagram
One-Sample t-Test Concept
                Sample Mean                     |                     |Population Mean ---->|<---- Comparison using t-test

Algorithm


Start


Read Merchandise Sales dataset using read.csv()


Display structure and summary of dataset


Select numerical column from dataset


Remove missing values if present


Define population mean


Apply one-sample t-test using t.test()


Display t-statistic, p-value, and confidence interval


Interpret the result


Stop



Pseudocode
BEGINRead Merchandise Sales datasetDisplay dataset structureDisplay dataset summarySelect numerical columnRemove missing valuesSet population meanPerform one-sample t-testDisplay t-statistic and p-valueInterpret resultEND

Output
Sample Output
One Sample t-testdata: data_columnt = 2.315df = 49p-value = 0.024alternative hypothesis:true mean is not equal to 50095 percent confidence interval:510.2  620.5sample estimates:mean of x565.4

Interpretation


If p-value < 0.05:
Reject the null hypothesis.
There is a significant difference between sample mean and population mean.


If p-value > 0.05:
Fail to reject the null hypothesis.
There is no significant difference between sample mean and population mean.



Conclusion
The one-sample t-test was successfully performed on the Merchandise Sales dataset using R. The test compared the sample mean with the specified population mean. Based on the p-value obtained, a conclusion was drawn regarding whether the sample mean significantly differs from the population mean. Statistical hypothesis testing helps in making data-driven decisions and validating assumptions about population parameters.*/