# 01_load_data.R
# Load and filter the Polity5 dataset to post-WW2 period (1946-1955)

library(haven)
library(dplyr)
library(here)

# Load the Polity5 dataset
polity_data <- read_sav(here("data", "p5v2018.sav"))

# Filter to post-WW2 period (1946-1955)
ww2_aftermath <- polity_data %>%
  filter(year >= 1946 & year <= 1955)
