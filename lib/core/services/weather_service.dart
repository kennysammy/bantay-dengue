class WeatherSnapshot {
  const WeatherSnapshot({required this.temperature, required this.condition, required this.rainChance});
  final double temperature;
  final String condition;
  final int rainChance;
}

abstract class WeatherService {
  Future<WeatherSnapshot> getWeather(String municipality);
}

class StubWeatherService implements WeatherService {
  @override
  Future<WeatherSnapshot> getWeather(String municipality) async {
    // TODO: Replace with real weather API client + API key from secure backend.
    return const WeatherSnapshot(temperature: 31.2, condition: 'Partly Cloudy', rainChance: 70);
  }
}
