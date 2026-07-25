
import 'package:weather_app/core/base_response/base_response.dart';
import 'package:weather_app/feature/weather/domain/entity/weather_entity.dart';

abstract class WeatherRepoContract {
  Future<BaseResponse<WeatherEntity>> getWeatherData(String city);

}