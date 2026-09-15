library(tidyverse)
library(readxl)

fishing <- read_excel("data/raw/commercial.xlsx", sheet = "Erie")

glimpse(fishing)

# What does one row represent?
## One row represents the weight(rounded pounds) of fish caught in a given year in a given region

# How would we look at our grain over time by region?

fishing |> 
  ggplot(aes(x = Year, y = `Grand Total`))+
  geom_line()

# What goes on the y-axis

nrow(fishing)

# We're about to move 7 columns into one. How many rows should we have?
## Multiply initial number of rows by how many columns we want to pivot
### 7 * 2562 = 17934

# Pivot

fishing_long <- fishing |> 
  pivot_longer(
    names_to = "region",
    values_to = "values",
    cols = !c(Year, Lake, Species, Comments)
  )
glimpse(fishing_long)

nrow(fishing_long)

# let's check out what we made
fishing_long |> 
  distinct(region)

# What is the grain now?
# What are the 7 regions?
fishing_long |> 
  filter(Year == 1885, Species == "Lake Whitefish") |> 
  select(region,values)

# How many levels are stacked into one column now?
fishing_long |> 
  filter(!region %in% c("U.S. Total", "Grand Total")) |> 
  summarise(total = sum(values, na.rm = TRUE))

fishing_long |>  
  filter(!region %in% c("U.S. Total", "Grand Total"),
         !is.na(values)) |> 
  mutate(species = fct_lump_n(Species, 6)) |> 
  ggplot(aes(x = Year, y = values, color = species))+
  scale_color_manual(values = palette.colors(7, "Okabe-Ito"))+
  geom_line()

# What if we widened the data?
fishing_long |> 
  select(Year, Species, region, values) |> 
  pivot_wider(names_from = region, values_from = values) |> 
  print(width = Inf)

# Choose a different sheet in the spreadsheet
# What is the grain?
# What is the total catch for that lake?
## What distinct regions are you left with?
## How many rows are you start with? How many did your pivot have?

### One row represents the weight(rounded pounds) of fish caught in a given year in a given region

huron <- read_excel("data/raw/commercial.xlsx", sheet = "Huron")
glimpse(huron)

huron_long <- fishing |> 
  pivot_longer(
    names_to = "region",
    values_to = "values",
    cols = !c(Year, Lake, Species, Comments)
  )
glimpse(huron_long)

huron |> 
  summarise(total = sum(`Grand Total`, na.rm = TRUE))
# total catch: 1631262

huron_long |> 
  distinct(region)
# distinct regions: Michigan, New York, Ohio, Pennsylvania, U.S. Total, Canada, Grand total

nrow(huron)
# 2582 rows
nrow(huron_long)
# 17934 rows