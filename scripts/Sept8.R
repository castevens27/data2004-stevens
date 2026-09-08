
# packages
library(tidyverse)

# load data
chocolate <- read_csv("data/raw/chocolate.csv")

glimpse(chocolate)

# filter by multiple conditions
chocolate |> 
  filter(company_location == "U.S.A.",
         rating >= 3.5) # the comma functions as an "and"

chocolate |> 
  filter(company_location == "U.S.A."|
         rating >= 3.5) # the bar function as an "or"

chocolate |> 
  filter(company_location %in% c("U.S.A.","France","Canada"))

# Write code that only shows reviews that are greater than or equal to 3.5 AND
# only for 2021 AND the location is either USA or Vietnam

chocolate |> 
  filter(rating >= 3.5,
         review_date == 2021,
         company_location %in% c("U.S.A.","Vietnam"))

# How to show the 10 highest rated bars
# Arrange

chocolate |> 
  select(rating, country_of_bean_origin) |> 
  arrange(desc(rating)) |> 
  head(10)

# Mutate
mean(chocolate$cocoa_percent)
# can't take an average of a character

chocolate |> 
  select(cocoa_percent) |> 
  mutate(cocoa_num = parse_number(cocoa_percent))  # we could use as.numeric if there werent a percent sign in the character

mean(chocolate$cocoa_num)

# grouped by summaries and arranging
chocolate |> 
  group_by(company_location) |> 
  summarise(
    n = n(),
    avg_rating = mean(rating, na.rm = TRUE),
    avg_cocoa = mean(rating, na.rm = TRUE)
  ) |> 
  slice_head(n=10)

# missingness
chocolate |> 
  group_by(company_location) |> 
  sum(is.na(rating))



