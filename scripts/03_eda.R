library(tidyverse)
library(skimr)
library(corrplot)
library(ggplot2)

eda_overview <- function(data) {
  glimpse(data)
  print(summary(data))
}

#correlation plot
correlation_plot =  function(data) {
  data %>%
  select(where(is.numeric)) %>%
  select(where(~ sd(.x, na.rm = TRUE) > 0)) %>%
  cor(use = "complete.obs") %>%
  corrplot(
  method = "color",
  tl.col = "black",
  tl.cex = 0.5,
  tl.srt = 90,
  cl.cex = 0.7
  )
}

#scatterplot 
scatter = function(data) {
 data %>%
  select(
    hospitalized_currently, 
    in_icu_currently, 
    on_ventilator_currently,
    positive_increase,
    negative_increase,
    positive_tests_antigen,
    positive_tests_antibody,
    death) %>%
  pivot_longer(
    cols = c(
      hospitalized_currently,
      in_icu_currently,
      on_ventilator_currently,
      positive_increase,
      negative_increase,
      positive_tests_antigen,
      positive_tests_antibody),
    names_to = "predictors",
    values_to = "values"
    ) %>%
  ggplot(aes(x= values, y= death)) + 
  geom_point(alpha = 0.6,size = 0.5, shape = 21, fill = "skyblue", color = "blue") +
  facet_wrap(~predictors, scales = "free") + 
  theme_minimal()
}

#barchart 
barchart = function(data) {
data %>%
  group_by(state) %>%
  summarise(
    total_deaths = sum(death, na.rm=TRUE)
  ) %>%
  ggplot(aes(x=state,y=total_deaths)) + 
  geom_col(color = "white",fill = "skyblue", width = 0.8) + 
  labs(
    title = "Total COVID Deaths Per State",
    x= "States",
    y= "Total Deaths Per State"
  ) +
  theme_minimal()
}

#linechart 
linechart = function(data) {
  data %>%
    group_by(date) %>%
    summarise(death = sum(death, na.rm = TRUE)) %>%
    ggplot(aes(x=date, y= death)) +
    geom_line()
}

#histogram 
histogram = function(data) {
  data %>%
    select(
      hospitalized_currently,
      in_icu_currently,
      negative_increase,
      on_ventilator_currently,
      positive_increase,
      positive_tests_antibody,
      positive_tests_antigen
    ) %>%
    pivot_longer(everything(),
                 names_to = "variables",
                 values_to = "values") %>%
    ggplot(aes(x=values, fill = variables)) +
    geom_histogram(bins = 25,  color = "white") +
    facet_wrap(~ variables, scales = "free") + 
    theme_classic() + 
    theme(legend.position = "none")
}

histogram(covid_cleaned)
linechart(covid_cleaned)
barchart(covid_cleaned)
scatter(covid_cleaned)
correlation_plot(covid_cleaned)

dev.copy(png, filename = here("output", "correlation_plot.png"), 
         width = 3000, height = 3000, res = 300)
dev.off()

ggsave(
  filename = here("output","histogram.png"),
  width = 16,
  height = 10,
  units = "in",
  dpi = 200,
)

ggsave(
  filename = here("output","linechart.png"),
  width = 16,
  height = 10,
  units = "in",
  dpi = 200,
)

ggsave(
  filename = here("output", "scatter.png"),
  width = 16,
  height = 12,
  units = "in",
  dpi = 300
)

ggsave(
  filename = here("output", "barchart.png"),
  width = 16,
  height = 12,
  units = "in",
  dpi = 300
)
