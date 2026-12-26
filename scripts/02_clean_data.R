library(here)
library(tidyverse)
library(janitor)

covid_19 = read_csv(here("data ","raw","covid_19.csv"))

covid_cleaned = covid_19 %>%
  mutate(date = ymd(date)) %>%   # change data format 
  clean_names() %>%
  select(    # remove variables 
    -data_quality_grade,
    -last_update_et,
    -date_modified,
    -check_time_et,
    -date_checked,
    -fips
  ) %>%
  mutate(across(everything(), ~replace_na(.x,0)))   #replace na values with 0 

write_csv(covid_cleaned, here("data ", "processed", "covid_cleaned.csv")) 


