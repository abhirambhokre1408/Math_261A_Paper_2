##############################################
# Math 261A – Project 2
# Crime Prediction Preprocessing Script
# Author: Abhiram Bhokre
##############################################

library(dplyr)
library(readr)
library(lubridate)
library(stringr)

# 1. Read dataset
df <- read_csv("Police_Department_Incident_Reports.csv")

# 2. Basic date/hour clean-up
df <- df %>%
  mutate(
    IncidentDate = as.Date(`Incident Date`),
    Year         = year(IncidentDate),
    Month        = month(IncidentDate),
    IncidentHour = hour(hms(`Incident Time`))
  )

# 3. Filter to 2023–2024
df <- df %>%
  filter(Year %in% c(2023, 2024))

# 4. Create violent flag
violent_categories <- c(
  "Assault", "Robbery", "Homicide",
  "Sex Offense", "Human Trafficking", "Arson", "Kidnapping"
)

df <- df %>%
  mutate(
    violent_flag = `Incident Category` %in% violent_categories,
    evening_flag = IncidentHour >= 17 & IncidentHour < 22
  )

# 5. Aggregate to neighborhood–year–month panel
panel_df <- df %>%
  group_by(`Analysis Neighborhood`, Year, Month) %>%
  summarise(
    total_incidents = n(),
    violent_incidents = sum(violent_flag, na.rm = TRUE),
    violent_share = violent_incidents / total_incidents,
    evening_share = mean(evening_flag, na.rm = TRUE),
    .groups = "drop"
  )

# Clean names
panel_df <- panel_df %>%
  rename(neighborhood = `Analysis Neighborhood`)

# 6. Create lag1_total_incidents per neighborhood
panel_df <- panel_df %>%
  arrange(neighborhood, Year, Month) %>%
  group_by(neighborhood) %>%
  mutate(lag1_total_incidents = lag(total_incidents, 1)) %>%
  ungroup()

# 7. Remove first-month rows that have missing lag values
panel_df <- panel_df %>% filter(!is.na(lag1_total_incidents))

# 8. Save dataset
write_csv(panel_df, "panel_df_final.csv")

panel_df %>% head(10)


##############################################
# END OF SCRIPT
##############################################

head(panel_df)
summary(panel_df)



