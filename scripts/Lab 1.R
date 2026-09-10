# packages
library(tidyverse)

# import and look
data <- read_csv("data/raw/co-est2025-alldata.csv",
                 locale = locale(encoding = "Latin1"),
                 col_types = cols(.default = col_character())
                 )

glimpse(data)
names(data)

## Who produced this? US Census Bureau
## What does the file contain? County and State population data
## What time period does it cover? 2020-2025

data_trimmed <- data |> 
  select(SUMLEV,REGION,DIVISION,STATE,COUNTY,STNAME,CTYNAME,POPESTIMATE2024,POPESTIMATE2025)

## Not every row represents the same kind of geographic observation
### 040 = state; 050 = county
### SUMLEV column

data_trimmed |> 
  slice_head(n=10)

# Declare the grain
## One row represents a geographic location
## One row represents either a county or a state
## One row represents a mixed state-county grain

data_trimmed_numeric <- data_trimmed |> 
  mutate(
    pop2025 = as.numeric(POPESTIMATE2025),
    pop2024 = as.numeric(POPESTIMATE2024)
  )

data_trimmed_numeric |> 
  filter(SUMLEV == "040") |> 
  summarise(total_pop_2025 = sum(pop2025))

# Estimated population for 2025: 341,784,857

data_trimmed_numeric |> 
  select(STNAME == "Kentucky",
         SUMLEV == "050")





