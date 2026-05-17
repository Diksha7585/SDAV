# Install ggplot2 package (run only once)
install.packages("ggplot2")

# Load ggplot2 library
library(ggplot2)

# Create data frame
students <- data.frame(
  Name = c("Aman", "Priya", "Rahul", "Sneha", "Karan"),
  Marks = c(82, 67, 91, 74, 88),
  Grade = c("A", "B", "A+", "B", "A")
)

# Display complete data frame
print("Student Data Frame:")
print(students)

# Subsetting students scoring above 75
high_scorers <- subset(students, Marks > 75)

# Display subset
print("Students Scoring Above 75:")
print(high_scorers)

# Create scatter plot
ggplot(students, aes(x = Name, y = Marks)) +
  geom_point(color = "blue", size = 4) +
  ggtitle("Scatter Plot of Student Marks") +
  xlab("Student Names") +
  ylab("Marks")

/*Problem Statement

Create a data frame with student names, marks, and grades. Perform subsetting to display students scoring above 75. Install and load the ggplot2 package. Create a simple scatter plot using the created data frame.

Theory

A data frame in R is a two-dimensional tabular data structure used to store data in rows and columns. Each column can contain different data types such as numeric, character, or factor.

Subsetting is the process of extracting specific rows or columns from a data frame based on a condition.

The ggplot2 package is a powerful visualization library in R used for creating graphs and plots using a layered grammar of graphics approach.

A scatter plot is used to represent the relationship between two variables using points plotted on Cartesian coordinates.

Understanding of Dataset

(Leave Blank)

Formulae / Mathematical Representation
Condition for Subsetting

Students with marks greater than 75:

Marks>75

Scatter Plot Representation

A scatter plot represents ordered pairs:

(x
i
	​

,y
i
	​

)

where:

x
i
	​

 = Student Name
y
i
	​

 = Marks obtained
Diagram
Scatter Plot Structure
Marks
 ^
 |
 |                  *
 |         *
 |    *
 |
 +--------------------------------> Student Names
Algorithm
Start
Install and load ggplot2 package
Create a data frame containing student names, marks, and grades
Display the complete data frame
Apply subsetting condition to filter students scoring above 75
Store filtered data into another data frame
Display subsetted data
Create a scatter plot using ggplot2
Display the graph
Stop
Pseudocode
BEGIN

Install ggplot2 package
Load ggplot2 library

Create data frame STUDENTS
    with Name, Marks, and Grade

Display STUDENTS

Create HIGH_SCORERS
    where Marks > 75

Display HIGH_SCORERS

Create scatter plot using:
    X-axis → Name
    Y-axis → Marks

Display plot

END
Output
Complete Data Frame
    Name   Marks Grade
1   Aman     82     A
2  Priya     67     B
3  Rahul     91    A+
4  Sneha     74     B
5  Karan     88     A
Students Scoring Above 75
    Name   Marks Grade
1   Aman     82     A
3  Rahul     91    A+
5  Karan     88     A
Scatter Plot

A scatter plot displaying student names on the X-axis and marks on the Y-axis is generated successfully.s*/