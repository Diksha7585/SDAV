# Function to compute average of a numeric vector

average_function <- function(x) {
  
  avg <- sum(x) / length(x)
  
  return(avg)
}

# Test the function

numbers <- c(10, 20, 30, 40, 50)

result <- average_function(numbers)

print(paste("Average is:", result))

# --------------------------------------------

# Program using if-else to classify a number

num <- as.numeric(readline(prompt = "Enter a number: "))

if(num > 0) {
  
  print("The number is Positive")
  
} else if(num < 0) {
  
  print("The number is Negative")
  
} else {
  
  print("The number is Zero")
}


/*Problem Statement

Create a function to compute the average of a numeric vector and test it. Write an R program using if-else to classify a number as positive, negative, or zero.

Theory

A function in R is a reusable block of code used to perform a specific task. Functions improve modularity, reduce repetition, and simplify program execution.

A numeric vector is a collection of numerical values stored in a single variable.

The average or arithmetic mean is calculated by dividing the sum of all observations by the total number of observations.

Conditional statements such as if, else if, and else are used to perform decision-making operations in R programs.

The if-else statement checks conditions and executes different blocks of code depending on whether the condition is true or false.

Understanding of Dataset

(Not Applicable)

Formulae / Mathematical Representation
Average Formula

x
ˉ
=
n
∑x
i
	​

	​


Where:

x
i
	​

 = Individual observations
n = Total number of observations
Positive Number Condition

x>0

Negative Number Condition

x<0

Zero Condition

x=0

Diagram
Function Execution Flow
Input Vector
     |
     v
Average Function
     |
     v
Average Output
If-Else Decision Flow
            Number
               |
     ---------------------
     |         |         |
   > 0       < 0       = 0
     |         |         |
 Positive   Negative    Zero
Algorithm
Part A: Average Function
Start
Define a function to compute average
Accept numeric vector as input
Calculate sum of vector elements
Divide by total number of elements
Return average value
Display result
Stop
Part B: Number Classification
Start
Input a number
Check if number > 0
If true, display Positive
Else check if number < 0
If true, display Negative
Otherwise display Zero
Stop
Pseudocode
BEGIN

Define average function

Input numeric vector

Calculate average

Display average

Input a number

IF number > 0
    Display Positive

ELSE IF number < 0
    Display Negative

ELSE
    Display Zero

END
Output
Average Function Output
Average is: 30
Number Classification Output
Enter a number: -8

The number is Negative
Conclusion

The R program successfully demonstrated the use of user-defined functions and conditional statements. A function was created to compute the average of a numeric vector and tested successfully. An if-else program was also implemented to classify numbers as positive, negative, or zero. These concepts are fundamental in R programming for performing calculations and decision-making operations efficiently.*/