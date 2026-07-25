
sealed class WeatherEvent {}

class WeatherInitial extends WeatherEvent {}

class WeatherSearch extends WeatherEvent {
  final String cityName;
  WeatherSearch(this.cityName);
}

