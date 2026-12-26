# COVID-19 
The purpose of this project is to analyze daily COVID-19 records to determine which variables was most strongly associated with death rates, using regression. 

## Data
The dataset has 48 variables with 14,303 observations. These observations are daily COVID records, recorded from different states. Variables included are: 
- Positive, negative, probable and pending cases
- Probable and pending cases
- Hospitilizations, icu and ventilator use
- Recoveries and deaths
- States, times and dates 
- Antibody and antigen test counts
- Increases in cases

## Methods
Exploratory data analysis was performed on the data after cleaning. This included providing summaries of the data and making visualizations to analyze relationships. 

Multiple Linear Regression and Lasso regression was used for variable selection and evaluating the relationships of the independent variables with the dependent variable. 

## How to Run
- Clone repository and open R project.
- Run "renv::restore()" in console to install packages.
- Render COVID-19.qmd file. 
