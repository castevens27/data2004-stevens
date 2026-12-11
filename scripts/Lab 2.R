# Lab 2: is this file ready to analyze?

library(tidyverse)


# you're a junior analyst at a state library association. a colleague
# downloaded the 2024 Public Libraries Survey and wants to compare
# library systems on visits, circulation, and programs.

# your supervisor wants an audit before anyone analyzes anything.

# nothing today is new. you've done every piece of this already.


# grain and key

libraries <- read_csv(
  "data/raw/PLS_FY24_AE_pud24i.csv",
  locale = locale(encoding = "latin1"),
  show_col_types = FALSE
)

glimpse(libraries)

# one row is one library system (administrative entity).

# the download also has an "outlet" file. it has more rows.
# why would it? (the user's guide will tell you.)
## some data is removed to protect the confidentiality of individuals

# which column should identify a row? FSCSKEY

nrow(libraries) - n_distinct(libraries$FSCSKEY)

# what did those tell you? FSCSKEY is unique
# what would it have meant if the count() came back with rows?


# let's focus on VISITS for now. what does this column mean?

# VISITS counts visits to the library in a year.
# before you run anything: what values would be impossible? negative numbers

libraries |>
  summarise(
    min_visits = min(VISITS, na.rm = TRUE),
    max_visits = max(VISITS, na.rm = TRUE)
  )

libraries |>
  filter(VISITS < 0) |>
  count(VISITS)

# how many different negative values? how many rows of each?
## five instances of -3 and 69 instances of -1

# is a negative number here bad data, missing data, or a code?
## -1 is missing data, -3 means the administrative entity is temporarily closed
# can you tell from the data alone?
## no you have to look at data documentation

# does R think any of these are missing? No

is.na(libraries$VISITS) |>
  table()

# on tuesday, NA told us THAT something was missing but not WHY.
# what's different here? -1 means something is missing


# go to the user's guide. for each negative value:
# what does it mean, in the guide's words? where did you find it?
## -1 is missing data, -3 means the administrative entity is temporarily closed

# do the two codes mean the same thing? No


# every numeric column has a flag column. find the one for VISITS. F_VISITS


# what does the flag tell you? does it tell the two codes apart?
## whether or not the data was estimated
## Yes it can tell the two codes apart

# make a clean version. VISITS stays exactly as it is.

libraries <- libraries |>
  mutate(visits_clean = if_else(VISITS %in% c(-1, -3), NA_real_, VISITS))

# why list the codes instead of writing VISITS < 0? 
## In case there are other negative values

# both codes just turned into NA. what did we lose? 
## the difference between missing and temporarily closed
# where can we still find it?
## F_VISITS. U_24 means temporarily closed


# did it do what we meant? three questions:
# same number of library systems? Yes
nrow(libraries)
# did every code become NA? No
n_distinct(libraries$VISITS)
# did anything else become NA? No

# does any of this matter?
## yes. if we had included negative values it could have messed up our analysis

# why is the raw mean lower? what's in each denominator?
## because there are negative values included in the raw mean
## 9249

# your turn :)
# get in your group project groups

# do that process for each of the following:
# TOTATTEN - program attendance
# TOTPRO - number of programs
# TOTCIR - total circulation

# you're not solving a new problem. same steps, different variable.
# everything you need is in the VISITS section.

# what should it measure? what would be impossible?
## TOTATTEN measures the total attendance of synchronous programs


# range. any odd values? how many of each?
libraries |>
  summarise(
    min_visits = min(TOTATTEN, na.rm = TRUE),
    max_visits = max(TOTATTEN, na.rm = TRUE)
  )
libraries |>
  filter(TOTATTEN < 0) |>
  count(TOTATTEN)
## TOTATTEN has two negative values





# what does the user's guide say they mean?
# ("we couldn't find it" is an answer. "we assumed" isn't.)
## TOTATTEN: -1 is missing, -3 is temporarily closed

# what's the flag column? (the names get shortened. look for it.)
## TOTATTEN: F_TOTATT


# clean version. keep the raw column.
libraries <- libraries |>
  mutate(totatten_clean = if_else(TOTATTEN %in% c(-1, -3), NA_real_, TOTATTEN))








# check it: same rows? every code became NA? nothing else did?
is.na(libraries$totatten_clean) |>
  table()







# mean before and after. big change or small?
libraries |> 
  summarise(
    raw_atten_mean = mean(TOTATTEN),
    atten_mean = mean(totatten_clean, na.rm = TRUE)
  )
## the mean after is significantly larger



# where are they? 

# recoding to NA fixes the number. does it finish the job?

# are the coded rows spread out, or do they bunch up?

# if someone compares circulation across states, what goes wrong?


# this is for you to answer
# is this file ready to analyze as is? 3-4 sentences.
## No. A lot of variables use negative numbers to represent somethings.  If we were to look
## averages or do other analysis of numbers, the negatives would make our answers wrong.