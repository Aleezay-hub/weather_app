# Weather App

A clean Flutter weather app that shows current conditions and a 7-day forecast for any city in the world.

## Features
- Search any city by name
- Current temperature, wind speed and weather condition
- 7-day forecast with high and low temperatures
- Loading and error states (e.g. "City not found")
- Gradient UI that works on mobile and web

## Screenshots
<p align="center">
  <img src="https://raw.githubusercontent.com/Aleezay-hub/weather_app/main/screenshots/home.png" width="250" alt="Home screen" />
  <img src="https://raw.githubusercontent.com/Aleezay-hub/weather_app/main/screenshots/search.png" width="250" alt="Search screen" />
</p>

## Tech Stack
- Flutter and Dart
- Open-Meteo API (weather and geocoding)
- `http` package for network requests
- `intl` package for date formatting

## What I Learned
- Making REST API calls and parsing JSON into models
- Handling async code with Future, async and await
- State management with StatefulWidget and setState
- Organizing a project into models, services, screens and widgets

## How to Run
```bash
git clone https://github.com/YOUR_USERNAME/weather_app.git
cd weather_app
flutter pub get
flutter run
```

## Author
Aleeza Begum