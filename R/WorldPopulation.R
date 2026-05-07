library(tidyverse)
library(readxl)

WorldPopuplation <- read_excel("data-raw/World_Population.xlsx", sheet = 1, range = "A17:BZ306") %>%
  select(-c("Index","Variant","Notes","Country code","Type","Parent code")) %>%
  rename(Country = `Region, subregion, country or area *`) %>%
  filter(!str_detect(Country, "Region|UN|World|income|developed|developing|Africa|Asia|Europe|Oceania|Latin")) %>%
  pivot_longer(names_to = "Year", values_to = "Population", cols = -Country) %>%
  mutate(Year = as.numeric(Year)) %>%
  mutate(Population = as.numeric(Population)) %>%
  filter(Year >= 1950, Year <= 2020)

usethis::use_data(WorldPopulation, overwrite = TRUE)
