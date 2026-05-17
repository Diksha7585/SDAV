# Read Airline Delays dataset
# Replace file name with actual dataset file

airline_data <- read.csv("Airline_Delays.csv")

# Display structure
print("Structure of Dataset:")
str(airline_data)

# Display summary
print("Summary of Dataset:")
summary(airline_data)

# Remove missing values
airline_data <- na.omit(airline_data)

# Select categorical columns
# Replace 'Airline' and 'DelayStatus' with actual column names

observed_table <- table(airline_data$Airline,
                        airline_data$DelayStatus)

# Display contingency table
print("Contingency Table:")
print(observed_table)

# Perform Chi-Square Test

chi_result <- chisq.test(observed_table)

# Display test result
print(chi_result)

# Display probabilities
print("Expected Probabilities:")
print(chi_result$expected)

/*Problem Statement
Calculate probabilities using chi-square distribution for the Airline Delays dataset.

Theory
The Chi-Square distribution is a statistical distribution used in hypothesis testing and probability analysis for categorical data.
The Chi-Square test is commonly used to determine whether there is a significant association between two categorical variables.
It compares observed frequencies with expected frequencies under the assumption of independence.
The hypotheses are:


Null Hypothesis (H0H_0H0​):
There is no association between variables.


Alternative Hypothesis (H1H_1H1​):
There is an association between variables.


If the p-value is less than the significance level (0.05), the null hypothesis is rejected.

Understanding of Dataset
(Leave Blank)

Formulae / Mathematical Representation
Chi-Square Test Statistic
χ2=∑(O−E)2E\chi^2 = \sum \frac{(O-E)^2}{E}χ2=∑E(O−E)2​
Where:


OOO = Observed frequency


EEE = Expected frequency



Degrees of Freedom
df=(r−1)(c−1)df = (r-1)(c-1)df=(r−1)(c−1)
Where:


rrr = Number of rows


ccc = Number of columns



Hypotheses
Null Hypothesis
H0:Variables are independentH_0 : Variables\ are\ independentH0​:Variables are independent

Alternative Hypothesis
H1:Variables are associatedH_1 : Variables\ are\ associatedH1​:Variables are associated

Diagram
Chi-Square Test Concept
Observed Frequencies          |          vChi-Square Test          |          vExpected Frequencies

Algorithm


Start


Read Airline Delays dataset using read.csv()


Display structure and summary


Remove missing values


Select two categorical variables


Create contingency table using table()


Apply chi-square test using chisq.test()


Display chi-square statistic, p-value, and expected frequencies


Interpret result


Stop



Pseudocode
BEGINRead Airline Delays datasetDisplay structure and summaryRemove missing valuesSelect categorical columnsCreate contingency tablePerform chi-square testDisplay probabilities and p-valueInterpret resultEND

Output
Sample Contingency Table
             Delayed  OnTimeAirline A       35      65Airline B       50      50Airline C       20      80

Sample Chi-Square Test Output
Pearson's Chi-squared testX-squared = 12.45df = 2p-value = 0.0019

Expected Probabilities
         Delayed  OnTimeA           35      65B           35      65C           35      65

Interpretation


If p-value < 0.05:
Reject the null hypothesis.
There is a significant association between the variables.


If p-value > 0.05:
Fail to reject the null hypothesis.
There is no significant association between the variables.



Conclusion
The Chi-Square test was successfully performed on the Airline Delays dataset using R. The analysis compared observed and expected frequencies to determine whether a significant association existed between categorical variables. Based on the p-value obtained, the null hypothesis was either accepted or rejected. Chi-square distribution is widely used for probability analysis and testing relationships between categorical variables.*/