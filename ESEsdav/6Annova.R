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

# Select columns
# Replace 'Delay' with numeric column
# Replace 'Airline' with grouping column containing 3 groups

delay <- airline_data$Delay
group <- airline_data$Airline

# Perform One-Way ANOVA

anova_result <- aov(delay ~ group, data = airline_data)

# Display ANOVA table
print(summary(anova_result))

/*Problem Statement
Perform one-way ANOVA to compare means across three groups of the Airline Delays dataset.

Theory
One-Way Analysis of Variance (ANOVA) is a statistical technique used to compare the means of three or more groups to determine whether at least one group mean differs significantly from the others.
ANOVA analyzes the variation within groups and between groups.
The hypotheses are:


Null Hypothesis (H0H_0H0​):
All group means are equal.


Alternative Hypothesis (H1H_1H1​):
At least one group mean differs.


If the p-value is less than the significance level (0.05), the null hypothesis is rejected.
One-way ANOVA is commonly used in statistical analysis when comparing multiple categories or groups.

Understanding of Dataset
(Leave Blank)

Formulae / Mathematical Representation
ANOVA F-Test Statistic
F=MSbetweenMSwithinF = \frac{MS_{between}}{MS_{within}}F=MSwithin​MSbetween​​
Where:


MSbetweenMS_{between}MSbetween​ = Mean Square Between Groups


MSwithinMS_{within}MSwithin​ = Mean Square Within Groups



Null Hypothesis
H0:μ1=μ2=μ3H_0 : \mu_1 = \mu_2 = \mu_3H0​:μ1​=μ2​=μ3​

Alternative Hypothesis
H1:At least one mean differsH_1 : At\ least\ one\ mean\ differsH1​:At least one mean differs

Diagram
One-Way ANOVA Concept
             Group Means Comparison        Group 1     Group 2     Group 3           |            |            |           --------------------------------                     ANOVA Test

Algorithm


Start


Read Airline Delays dataset using read.csv()


Display structure and summary


Remove missing values


Select numerical variable and grouping variable


Apply one-way ANOVA using aov()


Display ANOVA table


Compare p-value with significance level


Interpret result


Stop



Pseudocode
BEGINRead Airline Delays datasetDisplay structure and summaryRemove missing valuesSelect numerical columnSelect grouping columnPerform one-way ANOVADisplay ANOVA tableInterpret p-valueEND

Output
Sample ANOVA Table
             Df Sum Sq Mean Sq F value Pr(>F)group         2  1250    625    5.43   0.007Residuals    57  6550    114

Interpretation


If p-value < 0.05:
Reject the null hypothesis.
There is a significant difference among group means.


If p-value > 0.05:
Fail to reject the null hypothesis.
There is no significant difference among group means.



Conclusion
One-way ANOVA was successfully performed on the Airline Delays dataset using R. The analysis compared the means of three groups to determine whether significant differences existed among them. Based on the p-value obtained from the ANOVA table, the null hypothesis was either accepted or rejected. ANOVA is an effective statistical method for comparing multiple group means simultaneously.*/