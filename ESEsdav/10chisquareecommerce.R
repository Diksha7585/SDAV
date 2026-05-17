# Read E-commerce dataset
# Replace file name with actual dataset file

ecommerce_data <- read.csv("Ecommerce_Dataset.csv")

# Display structure
print("Structure of Dataset:")
str(ecommerce_data)

# Display summary
print("Summary of Dataset:")
summary(ecommerce_data)

# Remove missing values
ecommerce_data <- na.omit(ecommerce_data)

# Select two categorical columns
# Replace 'Category' and 'PaymentMode'
# with actual categorical column names

observed_table <- table(ecommerce_data$Category,
                        ecommerce_data$PaymentMode)

# Display contingency table
print("Contingency Table:")
print(observed_table)

# Perform Chi-Square Test for Independence

chi_result <- chisq.test(observed_table)

# Display test result
print(chi_result)

# Display expected frequencies
print("Expected Frequencies:")
print(chi_result$expected)

/*Problem Statement
Conduct a chi-square test for independence between two categorical variables in the E-commerce dataset.

Theory
The Chi-Square Test for Independence is a statistical test used to determine whether two categorical variables are associated or independent.
The test compares observed frequencies with expected frequencies under the assumption that the variables are independent.
The hypotheses are:


Null Hypothesis (H0H_0H0​):
The two categorical variables are independent.


Alternative Hypothesis (H1H_1H1​):
The two categorical variables are associated.


If the p-value is less than the significance level (0.05), the null hypothesis is rejected.
This test is commonly used in business analytics, survey analysis, and categorical data analysis.

Understanding of Dataset
(Leave Blank)

Formulae / Mathematical Representation
Chi-Square Test Statistic
χ2=∑(O−E)2E\chi^2 = \sum \frac{(O-E)^2}{E}χ2=∑E(O−E)2​
Where:


OOO = Observed frequency


EEE = Expected frequency



Expected Frequency
E=(Row Total)(Column Total)Grand TotalE = \frac{(Row\ Total)(Column\ Total)}{Grand\ Total}E=Grand Total(Row Total)(Column Total)​

Degrees of Freedom
df=(r−1)(c−1)df = (r-1)(c-1)df=(r−1)(c−1)

Diagram
Chi-Square Independence Test
Categorical Variable 1           |           |           v   Chi-Square Test           ^           |           |Categorical Variable 2

Algorithm


Start


Read E-commerce dataset using read.csv()


Display structure and summary


Remove missing values


Select two categorical variables


Create contingency table using table()


Apply chi-square test using chisq.test()


Display chi-square statistic, p-value, and expected frequencies


Interpret result


Stop



Pseudocode
BEGINRead E-commerce datasetDisplay structure and summaryRemove missing valuesSelect two categorical variablesCreate contingency tablePerform chi-square testDisplay p-value and expected frequenciesInterpret resultEND

Output
Sample Contingency Table
              CreditCard   UPI   CashElectronics       40       25     15Clothing          30       35     20Groceries         20       40     25

Sample Chi-Square Test Output
Pearson's Chi-squared testX-squared = 10.82df = 4p-value = 0.028

Expected Frequencies
              CreditCard   UPI   CashElectronics      30.5     33.2   16.3Clothing         32.1     34.8   18.1Groceries        27.4     32.0   25.6

Interpretation


If p-value < 0.05:
Reject the null hypothesis.
The categorical variables are associated.


If p-value > 0.05:
Fail to reject the null hypothesis.
The categorical variables are independent.



Conclusion
The Chi-Square Test for Independence was successfully performed on the E-commerce dataset using R. The test analyzed the relationship between two categorical variables by comparing observed and expected frequencies. Based on the p-value obtained, the variables were determined to be either associated or independent. This statistical method is widely used for analyzing categorical data relationships in real-world applications.*/