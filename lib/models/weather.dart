class Weather {
  final double temperature;
  final double windSpeed;
  final int weatherCode;
  final List<DailyForecast> daily;

  Weather({
    required this.temperature,
    required this.windSpeed,
    required this.weatherCode,
    required this.daily,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    final current = json['current_weather'];
    final d = json['daily'];

    final List<DailyForecast> days = [];
    for (int i = 0; i < d['time'].length; i++) {
      days.add(DailyForecast(
        date: d['time'][i],
        maxTemp: d['temperature_2m_max'][i].toDouble(),
        minTemp: d['temperature_2m_min'][i].toDouble(),
        weatherCode: d['weathercode'][i],
      ));
    }

    return Weather(
      temperature: current['temperature'].toDouble(),
      windSpeed: current['windspeed'].toDouble(),
      weatherCode: current['weathercode'],
      daily: days,
    );
  }
}

class DailyForecast {
  final String date;
  final double maxTemp;
  final double minTemp;
  final int weatherCode;

  DailyForecast({
    required this.date,
    required this.maxTemp,
    required this.minTemp,
    required this.weatherCode,
  });
}