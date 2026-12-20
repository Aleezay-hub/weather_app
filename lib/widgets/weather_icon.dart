import 'package:flutter/material.dart';

class WeatherInfo {
  final IconData icon;
  final String label;
  WeatherInfo(this.icon, this.label);
}

WeatherInfo getWeatherInfo(int code) {
  if (code == 0) return WeatherInfo(Icons.wb_sunny, 'Clear sky');
  if (code <= 3) return WeatherInfo(Icons.wb_cloudy, 'Partly cloudy');
  if (code <= 48) return WeatherInfo(Icons.foggy, 'Foggy');
  if (code <= 57) return WeatherInfo(Icons.grain, 'Drizzle');
  if (code <= 67) return WeatherInfo(Icons.umbrella, 'Rain');
  if (code <= 77) return WeatherInfo(Icons.ac_unit, 'Snow');
  if (code <= 82) return WeatherInfo(Icons.water_drop, 'Rain showers');
  if (code <= 86) return WeatherInfo(Icons.ac_unit, 'Snow showers');
  return WeatherInfo(Icons.thunderstorm, 'Thunderstorm');
}