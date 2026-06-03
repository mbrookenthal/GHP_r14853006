# How many new dengue cases were reported in 2023?

setwd("~/Desktop/GHP_r14853006")
library(readr)
library(dplyr)
library (tidyverse)

dengue <- read_csv("dengue_assignment.csv")

glimpse(dengue)

total_cases_2023 <- dengue %>%
  filter(year == 2023) %>%
  summarise(total_cases = sum(case_number, na.rm = TRUE))

print(total_cases_2023)