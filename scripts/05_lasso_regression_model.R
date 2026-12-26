library(glmnet)
library(dplyr)

y = covid_cleaned$death #response variable 

x = covid_cleaned %>% #predictor variables 
  select(-c(1,2,7,16,22,23,41)) %>%
  data.matrix()

set.seed(123)  #fit model 
cv_model = cv.glmnet(x,y,alpha=1)

coef(cv_model, s="lambda.1se")  #coefficients with larger lambda

pred = predict(cv_model, newx = x, s = "lambda.1se")
lasso_rmse = sqrt(mean((y - pred)^2))
