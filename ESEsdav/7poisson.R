# Read Merchandise Sales dataset
# Replace file name with actual dataset file

sales_data <- read.csv("Merchandise_Sales.csv")

# Display structure
print("Structure of Dataset:")
str(sales_data)

# Display summary
print("Summary of Dataset:")
summary(sales_data)

# Remove missing values
sales_data <- na.omit(sales_data)

# Select numerical column
# Replace 'Sales' with actual numeric column name

data_column <- sales_data$Sales

# Calculate mean (lambda for Poisson distribution)

lambda <- mean(data_column)

# Define number of events
# Replace 5 with desired number of events

x <- 5

# Calculate Poisson Probability

poisson_probability <- dpois(x, lambda)

# Display result

print(paste("Mean (Lambda):", lambda))
print(paste("Probability of", x, "events:", poisson_probability))


/*Problem Statement

Use Poisson distribution to find the probability of events occurring in a fixed interval in the Merchandise Sales dataset.

Theory

Poisson distribution is a discrete probability distribution used to measure the probability of a given number of events occurring within a fixed interval of time or space.

It is applicable when:

Events occur independently
Average rate of occurrence remains constant
Events cannot occur simultaneously

The mean number of occurrences is represented by λ (lambda).

The Poisson distribution is commonly used for modeling sales, arrivals, defects, and event frequencies.

Understanding of Dataset

(Leave Blank)

Formulae / Mathematical Representation
Poisson Probability Formula

P(X=x)=
x!
e
−λ
λ
x
	​


Where:

X = Random variable
x = Number of occurrences
λ = Mean rate of occurrence
e = Euler’s constant
Mean of Poisson Distribution

λ=
x
ˉ

Diagram
Poisson Distribution Shape
Probability
   ^
   |        *
   |      * * *
   |    * * * * *
   +------------------> Number of Events
Algorithm
Start
Read Merchandise Sales dataset using read.csv()
Display structure and summary
Remove missing values
Select numerical column from dataset
Calculate mean value (λ)
Define number of events x
Apply Poisson distribution using dpois()
Display probability result
Stop
Pseudocode
BEGIN

Read Merchandise Sales dataset

Display structure and summary

Remove missing values

Select numerical column

Calculate mean value (lambda)

Set number of events x

Calculate Poisson probability

Display probability

END
Output
Sample Output
Mean (Lambda): 4.8

Probability of 5 events: 0.1747
Interpretation

The calculated probability represents the likelihood of observing exactly 5 events occurring within a fixed interval based on the average rate of occurrence in the dataset.

Conclusion

Poisson distribution was successfully applied to the Merchandise Sales dataset to calculate the probability of events occurring within a fixed interval. The mean of the dataset was used as the Poisson parameter (λ). This statistical method is useful for analyzing event frequencies and predicting occurrence probabilities in real-world applications such as sales and transaction analysis.*/