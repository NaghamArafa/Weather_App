import 'package:injectable/injectable.dart';
import 'package:weather_app/feature/weather/api/api_client.dart';
import 'package:weather_app/feature/weather/data/model/weather_model.dart';

@LazySingleton()

class WeatherRemoteDataSource {
  final ApiClient _apiClient;

  WeatherRemoteDataSource(this._apiClient);

  Future<Weather> getWeatherData(String cityName) {
    return _apiClient.getWeatherData(cityName);
  }
}
