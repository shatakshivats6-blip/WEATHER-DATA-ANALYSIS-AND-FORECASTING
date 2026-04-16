# Weather Data Analysis and Forecasting Using R

![R](https://img.shields.io/badge/R-4.3+-276DC3?style=flat&logo=r&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green.svg)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)

A comprehensive weather data analysis and forecasting system developed in R that analyzes historical weather patterns and generates accurate predictions using time series modeling techniques.

---

## 📋 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Technologies Used](#technologies-used)
- [Installation](#installation)
- [Usage](#usage)
- [Methodology](#methodology)
- [Results](#results)
- [Project Structure](#project-structure)
- [Future Enhancements](#future-enhancements)
- [Contributing](#contributing)
- [License](#license)
- [Author](#author)

---

## 🌦️ Overview

This project implements a complete weather data analysis pipeline that:
- Processes historical weather data (temperature, rainfall, humidity)
- Performs statistical analysis and correlation studies
- Generates forecasts using ARIMA time series models
- Creates publication-quality visualizations
- Provides seasonal decomposition analysis

The system is designed to help users understand weather patterns and make data-driven decisions for agriculture, transportation, disaster management, and other weather-dependent activities.

---

## ✨ Features

| Feature | Description |
|---------|-------------|
| **Data Processing** | Load weather data from CSV or generate synthetic data |
| **Statistical Analysis** | Descriptive statistics, correlations, monthly aggregations |
| **Time Series Visualization** | Line plots, bar charts, seasonal pattern graphs |
| **ARIMA Forecasting** | 12-month forecasts with confidence intervals |
| **Seasonal Decomposition** | STL decomposition (trend, seasonal, residual) |
| **Export Capabilities** | Save processed data and forecast results |

---

## 🛠️ Technologies Used

- **R Programming Language** (v4.3+)
- **ggplot2** - Data visualization
- **dplyr** - Data manipulation
- **forecast** - Time series forecasting
- **readr** - Data import
- **lubridate** - Date-time handling
- **scales** - Scale functions for visualization

---

## 📥 Installation

### Prerequisites
- R (version 4.3 or higher)
- RStudio (recommended)

### Step 1: Clone the Repository
```bash
git clone https://github.com/shatakshivats/weather-data-analysis.git
cd weather-data-analysis
```

### Step 2: Install Required Packages
```r
install.packages(c("ggplot2", "dplyr", "forecast", "readr", "lubridate", "scales"))
```

### Step 3: Run the Analysis
```r
source("whea.r")
```

---

## 🚀 Usage

### Basic Usage
```r
# Load the script
source("whea.r")

# The script will automatically:
# 1. Load or generate weather data
# 2. Perform statistical analysis
# 3. Generate visualizations
# 4. Create forecasts
# 5. Export results
```

### Using Your Own Data
Place your weather data CSV file in the project directory with the following columns:
- `date` - Date in YYYY-MM-DD format
- `temp` - Temperature in Celsius
- `rainfall` - Rainfall in millimeters
- `humidity` - Relative humidity percentage

The script will automatically detect and use your data file.

---

## 📊 Methodology

### 1. Data Collection & Preprocessing
- Load historical weather data or generate synthetic data
- Extract date components (year, month)
- Handle missing values and outliers

### 2. Exploratory Data Analysis
```r
# Descriptive statistics
summary_stats <- weather %>%
  summarise(
    temp_mean = mean(temp, na.rm = TRUE),
    temp_sd = sd(temp, na.rm = TRUE),
    rainfall_mean = mean(rainfall, na.rm = TRUE),
    rainfall_sd = sd(rainfall, na.rm = TRUE),
    humidity_mean = mean(humidity, na.rm = TRUE),
    humidity_sd = sd(humidity, na.rm = TRUE)
  )
```

### 3. Time Series Modeling
- Convert data to time series format with monthly frequency
- Build ARIMA models using `auto.arima()`
- Generate 12-month forecasts

### 4. Seasonal Decomposition
```r
temp_decomp <- stl(weather_ts_temp, s.window = "periodic")
plot(temp_decomp, main = "Temperature Seasonal Decomposition")
```

### 5. Visualization
- Time series plots for each parameter
- Seasonal pattern analysis
- Forecast plots with confidence intervals

---

## 📈 Results

### Statistical Summary
| Parameter | Mean | Std Dev | Range |
|-----------|------|---------|-------|
| Temperature (°C) | 10.0 | 7.2 | 0-20 |
| Rainfall (mm) | 80.0 | 28.3 | 40-120 |
| Humidity (%) | 60.0 | 12.2 | 40-80 |

### Correlation Analysis
- **Temperature vs Rainfall**: -0.65 (negative correlation)
- **Temperature vs Humidity**: +0.72 (positive correlation)

### Forecast Accuracy
The ARIMA models provide reliable 12-month forecasts with:
- Temperature predictions: 8-18°C range
- Rainfall predictions: 100-120mm peak during wet season

---

## 📁 Project Structure

```
weather-data-analysis/
├── whea.r                          # Main R script
├── weather_data.csv                # Sample data (optional)
├── weather_data_processed.csv      # Output processed data
├── temperature_time_series.png     # Temperature plot
├── rainfall_time_series.png        # Rainfall plot
├── avg_monthly_temperature.png     # Seasonal temperature
├── temperature_forecast.png        # Temperature forecast
├── rainfall_forecast.png           # Rainfall forecast
├── README.md                       # This file
└── docs/
    └── Weather_Data_Analysis_Report.docx  # Project report
```

---

## 🔮 Future Enhancements

- [ ] Integration with real-time weather APIs (OpenWeatherMap, WeatherAPI)
- [ ] Machine learning models (LSTM, Random Forest, XGBoost)
- [ ] Web-based dashboard using Shiny
- [ ] Additional weather parameters (wind speed, pressure, visibility)
- [ ] Ensemble forecasting combining multiple models
- [ ] Extreme weather event detection and alerts
- [ ] Automated email reports
- [ ] REST API for programmatic access

---

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 👨‍💻 Author

**Shatakshi Vats**
- UID: 25BCD10128
- Institution: Chandigarh University
- Program: Bachelor of Computer Applications (Data Science & AI)
- Year: 2026

---

## 🙏 Acknowledgments

- Chandigarh University for providing the platform for this project
- R Core Team for the excellent statistical computing environment
- Hadley Wickham and the tidyverse team for ggplot2 and dplyr
- Rob J Hyndman for the forecast package

---

## 📞 Contact

For questions or suggestions, please reach out via:
- Email: [your-email@example.com]
- LinkedIn: [Your LinkedIn Profile]
- GitHub: [@shatakshivats](https://github.com/shatakshivats)

---

<p align="center">
  <i>Made with ❤️ and R</i>
</p>
