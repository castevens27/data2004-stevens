# Lab 2

# We'll start by working with the actual crashes and persons fully 
library(tidyverse)

crashes <- read_csv("data/raw/crashes.csv")
persons <- read_csv("data/raw/person.csv")

# 1: Make a table of person records for female pedestrians 
female_pedestrians <- persons |> 
  filter(PERSON_TYPE == "Pedestrian",
         PERSON_SEX == "F")
glimpse(female_pedestrians)
## what does one row represent? 
### One row represents a female pedestrian involved in a crash

# 2: Keep only the crashes that involved at least one female pedestrian. 
# Keep COLLISION_ID, BOROUGH, and the five vehicle type columns. 
# how can we select every variable that starts with "VEHICLE TYPE CODE"?
crashes_core <- crashes |> 
  select(
    COLLISION_ID,
    BOROUGH,
    contains("VEHICLE TYPE CODE")
  )
glimpse(crashes_core)

female_pedestrian_crashes <- crashes_core |> 
  semi_join(female_pedestrians, join_by(COLLISION_ID))
glimpse(female_pedestrian_crashes)

# does one row still represent one crash? check it. 
## One row represents the location and vehicle type of a collision that involved a female pedestrian

# why a filtering join instead of a mutating join? 
## We're looking at the crashes information, not the persons information

# 3: Right now the vehicle types are columns. We want one row per vehicle. 
# before writing your code, how many rows should we have? 
### 5*4940=24700
female_pedestrian_crashes_long <- female_pedestrian_crashes |> 
  pivot_longer(
    names_to = "vehicle",
    values_to = "values",
    cols = !c(BOROUGH,COLLISION_ID)
  )
glimpse(female_pedestrian_crashes_long)
# how many missing values are in the new dataframe? 

# why do we think that slots 3, 4, and 5 have so many more missing values? 

# does every crash have a first vehicle recorded? 

# are we safe to drop missing values?

# 5: what kinds of vehicles are involved in crashes with a female pedestrian? 
vehicle_records |> 
  count(vehicle_type, sort = TRUE) |> 
  print(n = 40)