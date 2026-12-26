#linear model 
linear_model = lm(death ~ hospitalized_currently + in_icu_currently +
                   on_ventilator_currently + positive_increase + negative_increase +
                   positive_tests_antigen + positive_tests_antibody +
                   negative_tests_antibody, data = covid_cleaned)


summary(linear_model)
linear_rmse <- sqrt(mean(linear_model$residuals^2))

residuals = residuals(linear_model)
head(residuals,100)





