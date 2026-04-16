# -------------------------------
# Weather Data Analysis Project
# -------------------------------

# Load libraries
library(ggplot2)
library(dplyr)
library(forecast)
library(readr)
library(lubridate)
library(scales)

# Utility: save plot if running non-interactively
save_plot <- function(plot_obj, filename, width = 10, height = 6) {
  ggsave(filename, plot = plot_obj, width = width, height = height, dpi = 300)
}

# Step 1: Load or create dataset
data_file <- "weather_data.csv"
if (file.exists(data_file)) {
  weather <- read_csv(data_file, show_col_types = FALSE)
  weather <- weather %>%
    mutate(date = as.Date(date),
           month = month(date),
           year = year(date))
} else {
  set.seed(123)
  dates <- seq(as.Date("2021-01-01"), by = "month", length.out = 36)
  weather <- tibble(
    date = dates,
    year = year(dates),
    month = month(dates),
    temp = round(10 + 10 * sin(2 * pi * month / 12) + rnorm(length(dates), sd = 2), 1),
    rainfall = round(80 + 40 * cos(2 * pi * month / 12) + rnorm(length(dates), sd = 10), 1),
    humidity = round(60 + 15 * sin(2 * pi * month / 12 + 1) + rnorm(length(dates), sd = 5), 1)
  )
}

# Step 2: Descriptive statistics
summary_stats <- weather %>%
  summarise(
    temp_mean = mean(temp, na.rm = TRUE),
    temp_sd = sd(temp, na.rm = TRUE),
    rainfall_mean = mean(rainfall, na.rm = TRUE),
    rainfall_sd = sd(rainfall, na.rm = TRUE),
    humidity_mean = mean(humidity, na.rm = TRUE),
    humidity_sd = sd(humidity, na.rm = TRUE)
  )
print(summary_stats)

monthly_summary <- weather %>%
  group_by(month) %>%
  summarise(
    avg_temp = mean(temp, na.rm = TRUE),
    avg_rainfall = mean(rainfall, na.rm = TRUE),
    avg_humidity = mean(humidity, na.rm = TRUE)
  )
print(monthly_summary)

# Step 3: Time series visualization
plot_temp <- ggplot(weather, aes(x = date, y = temp)) +
  geom_line(color = "steelblue", size = 1) +
  geom_point(color = "darkred", size = 2) +
  labs(title = "Monthly Temperature Over Time", x = "Date", y = "Temperature (°C)") +
  scale_x_date(date_labels = "%b %Y", date_breaks = "3 months") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
print(plot_temp)
save_plot(plot_temp, "temperature_time_series.png")

plot_rain <- ggplot(weather, aes(x = date, y = rainfall)) +
  geom_col(fill = "skyblue") +
  labs(title = "Monthly Rainfall Over Time", x = "Date", y = "Rainfall (mm)") +
  scale_x_date(date_labels = "%b %Y", date_breaks = "3 months") +
  theme_classic() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
print(plot_rain)
save_plot(plot_rain, "rainfall_time_series.png")

# Step 4: Seasonal averages by month
plot_seasonal <- ggplot(monthly_summary, aes(x = factor(month), y = avg_temp, group = 1)) +
  geom_line(color = "darkgreen", size = 1) +
  geom_point(size = 3, color = "darkgreen") +
  labs(title = "Average Monthly Temperature", x = "Month", y = "Avg Temp (°C)") +
  theme_minimal()
print(plot_seasonal)
save_plot(plot_seasonal, "avg_monthly_temperature.png")

# Step 5: Correlation analysis
cor_temp_rain <- cor(weather$temp, weather$rainfall, use = "complete.obs")
cor_temp_humidity <- cor(weather$temp, weather$humidity, use = "complete.obs")
cat("Correlation temp vs rainfall:", round(cor_temp_rain, 3), "\n")
cat("Correlation temp vs humidity:", round(cor_temp_humidity, 3), "\n")

# Step 6: Forecasting temperature and rainfall
weather_ts_temp <- ts(weather$temp, frequency = 12, start = c(min(weather$year), min(weather$month)))
weather_ts_rain <- ts(weather$rainfall, frequency = 12, start = c(min(weather$year), min(weather$month)))

temp_model <- auto.arima(weather_ts_temp)
rain_model <- auto.arima(weather_ts_rain)

temp_forecast <- forecast(temp_model, h = 12)
rain_forecast <- forecast(rain_model, h = 12)

plot(temp_forecast, main = "Temperature Forecast for Next 12 Months")
plot(rain_forecast, main = "Rainfall Forecast for Next 12 Months")

# Save forecast plots
png("temperature_forecast.png", width = 1000, height = 700)
plot(temp_forecast, main = "Temperature Forecast for Next 12 Months")
dev.off()

png("rainfall_forecast.png", width = 1000, height = 700)
plot(rain_forecast, main = "Rainfall Forecast for Next 12 Months")
dev.off()

# Step 7: Seasonal decomposition
temp_decomp <- stl(weather_ts_temp, s.window = "periodic")
plot(temp_decomp, main = "Temperature Seasonal Decomposition")

rain_decomp <- stl(weather_ts_rain, s.window = "periodic")
plot(rain_decomp, main = "Rainfall Seasonal Decomposition")

# Optional data export
write_csv(weather, "weather_data_processed.csv")
cat("Processed weather data saved to weather_data_processed.csv\n")
