# library
# install.packages("tidyverse")
library(tidyverse)
# what is our wd(working drive)?
getwd()
# download the files from canvas
population_csv <- read_csv("data/raw/API_SP.POP.TOTL_DS2_en_csv_v2_285942.csv")
# remove unnecessary lines
population_csv <- read_csv("data/raw/API_SP.POP.TOTL_DS2_en_csv_v2_285942.csv",
                           skip = 4)

glimpse(population_csv)

# look at the first 6 values
population_csv |> 
  select(...71) |> 
  head()

# look at the last 6 values
population_csv |> 
  select(...71) |> 
  tail()

# how many rows are empty?
sum(is.na(population_csv$...71))

# remove column since it is empty
population_csv <- population_csv |> 
  select(-...71)

glimpse(population_csv)

# open the excel file
library(readxl)

population_xls <- read_excel("data/raw/API_SP.POP.TOTL_DS2_en_excel_v2_290931.xls",
                             sheet = "Data", skip = 3)

# read in JSON file
download.file("https://api.worldbank.org/v2/country/all/indicator/SP.POP.TOTL?date=2020%3A2024&format=json&per_page=20000",
              destfile = "data/raw/population_json.json",
              mode = "wb")

install.packages("jsonlite")
library(jsonlite)

population_json_raw <- read_json("data/raw/population_json.json")

population_obs <- population_json_raw[[2]]
glimpse(population_obs)

population_json_simple <- read_json("data/raw/population_json.json",
                                    simplifyVector = TRUE)
population_obs <- population_json_simple[[2]]
glimpse(population_obs)
