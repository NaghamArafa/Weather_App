import 'package:weather_app/feature/weather/data/model/weather_model.dart';
import 'package:weather_app/feature/weather/domain/entity/weather_entity.dart';

extension WeatherMapper on Weather {
  WeatherEntity toEntity() {
    return WeatherEntity(
      // Location Data
      city: location?.name ?? '',
      region: location?.region ?? '',
      country: location?.country ?? '',
      localTime: location?.localtime ?? '',

      // Temperature Data
      temperatureC: current?.tempC ?? 0.0,
      temperatureF: current?.tempF ?? 0.0,
      feelsLike: current?.feelslikeC ?? 0.0,

      // Weather Conditions
      humidity: current?.humidity ?? 0,
      windSpeed: current?.windKph ?? 0.0,
      windDirection: current?.windDir ?? '',

      // Atmosphere & Environment
      pressure: current?.pressureMb ?? 0.0,
      visibility: current?.visKm ?? 0.0,
      uv: current?.uv ?? 0.0,
      cloud: current?.cloud ?? 0,

      // Status Flags
      isDay: (current?.isDay ?? 0) == 1,
      chanceOfRain: current?.chanceOfRain ?? 0,

      // Condition Details
      condition: current?.condition?.text ?? '',
      icon: current?.condition?.icon != null
          ? 'https:${current!.condition!.icon}'
          : '',
    );
  }
}