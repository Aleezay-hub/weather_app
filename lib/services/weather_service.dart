import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather.dart';

class WeatherService {
  Future<Map<String, dynamic>> getCoordinates(String city) async {
    final url = Uri.parse(
      'https://geocoding-api.open-meteo.com/v1/search?name=$city&count=1',
    );
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Could not search for city');
    }

    final data = jsonDecode(response.body);
    if (data['results'] == null || data['results'].isEmpty) {
      throw Exception('City not found');
    }

    final place = data['results'][0];
    return {
      'name': place['name'],
      'country': place['country'] ?? '',
      'lat': place['latitude'],
      'lon': place['longitude'],
    };
  }

  Future<Weather> getWeather(double lat, double lon) async {
    final url = Uri.parse(
      'https://api.open-meteo.com/v1/forecast'
      '?latitude=$lat&longitude=$lon'
      '&current_weather=true'
      '&daily=weathercode,temperature_2m_max,temperature_2m_min'
      '&timezone=auto',
    );
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Could not load weather');
    }

    return Weather.fromJson(jsonDecode(response.body));
  }
}