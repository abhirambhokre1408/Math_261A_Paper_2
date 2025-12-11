##############################################
# Math 261A – Project 2
# Crime Prediction Modeling Script
# Author: Abhiram Bhokre
##############################################

library(dplyr)
library(ggplot2)
library(fixest)

# Load processed panel dataset
panel_df <- read_csv("panel_df_final.csv")

# -----------------------
# Model 1: Pooled OLS
# -----------------------
model1 <- lm(
  total_incidents ~ lag1_total_incidents + violent_share + evening_share,
  data = panel_df
)
summary(model1)

# -----------------------
# Model 2: Fixed Effects
# -----------------------
model2 <- feols(
  total_incidents ~ lag1_total_incidents + violent_share + evening_share |
    neighborhood + Year + Month,
  data = panel_df
)

summary(model2)

# -----------------------
# Visualizations (matching peer style)
# -----------------------

# 1. Distribution of total incidents
ggplot(panel_df, aes(total_incidents)) +
  geom_histogram(fill="steelblue", bins=40) +
  labs(title="Distribution of Monthly Crime Counts",
       x="Total Incidents", y="Frequency")


# 2. Lag plot (lag1_total_incidents vs total_incidents)
ggplot(panel_df, aes(lag1_total_incidents, total_incidents)) +
  geom_point(alpha=0.5) +
  geom_smooth(method="lm", se=FALSE, color="red") +
  labs(title="Lagged Crime vs Current Month Crime",
       x="Lag 1 Total Incidents", y="Total Incidents")


# 3. violent_share vs total_incidents
ggplot(panel_df, aes(violent_share, total_incidents)) +
  geom_point(alpha=0.5) +
  geom_smooth(method="lm", se=FALSE, color="red") +
  labs(title="Relationship Between Violent Crime Share and Total Crime",
       x="Violent Crime Share", y="Total Incidents")


monthly_avg <- panel_df %>%
  group_by(Year, Month) %>%
  summarize(avg_incidents = mean(total_incidents, na.rm = TRUE)) %>%
  ungroup()

monthly_avg$MonthLabel <- monthly_avg$Year + (monthly_avg$Month - 1)/12

ggplot(monthly_avg, aes(x = MonthLabel, y = avg_incidents)) +
  geom_line(color = "black") +
  geom_point() +
  labs(
    x = "Year",
    y = "Average Total Incidents",
    title = "Average Total Incidents Over Time"
  ) +
  theme_minimal()



# -----------------------
# 5. Four-panel figure (same style as peer)
# -----------------------
library(patchwork)

## 1. Histogram of Total Incidents
p1 <- ggplot(panel_df, aes(total_incidents)) +
  geom_histogram(fill = "#2C7BB6", bins = 40) +
  labs(
    title = "Distribution of Monthly Incident Totals",
    x = "Total Incidents (per Neighborhood–Month)",
    y = "Count of Neighborhood–Months"
  ) +
  theme_bw()

## 2. Lagged vs Current Incidents
p2 <- ggplot(panel_df, aes(lag1_total_incidents, total_incidents)) +
  geom_point(alpha = 0.5) +
  geom_smooth(method = "lm", se = FALSE, color = "red") +
  labs(
    title = "Lagged Incidents vs. Current Incidents",
    x = "Incidents in Previous Month",
    y = "Incidents in Current Month"
  ) +
  theme_bw()

## 3. Violent Share vs Total Incidents
p3 <- ggplot(panel_df, aes(violent_share, total_incidents)) +
  geom_point(alpha = 0.5) +
  geom_smooth(method = "lm", se = FALSE, color = "red") +
  labs(
    title = "Relationship Between Violent Share and Total Incidents",
    x = "Share of Incidents Classified as Violent",
    y = "Total Incidents"
  ) +
  theme_bw()

## 4. Seasonal Pattern of Crime
avg_month <- panel_df %>%
  group_by(Month) %>%
  summarise(mean_incidents = mean(total_incidents))

p4 <- ggplot(avg_month, aes(Month, mean_incidents)) +
  geom_line(color = "blue", size = 1) +
  geom_point(size = 2) +
  labs(
    title = "Seasonal Pattern of Crime: Average Incidents by Month",
    x = "Month (1–12, covering 2023–2024)",
    y = "Average Total Crime Incidents"
  ) +
  scale_x_continuous(breaks = seq(1, 12, 1)) +
  theme_bw()

## Combine all
four_panel <- (p1 | p2) / (p3 | p4)

ggsave("Paper/incidents_four_panel.png", four_panel, width = 11, height = 8)
