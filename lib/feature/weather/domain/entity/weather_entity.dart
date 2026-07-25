class WeatherEntity {
  final String city;
  final String region;
  final String country;
  final String localTime;

  final double temperatureC;
  final double temperatureF;

  final double feelsLike;

  final int humidity;
  final double windSpeed;
  final String windDirection;

  final double pressure;
  final double visibility;
  final double uv;
  final int cloud;

  final bool isDay;
  final int chanceOfRain;

  final String condition;
  final String icon;

  const WeatherEntity({
    required this.city,
    required this.region,
    required this.country,
    required this.localTime,
    required this.temperatureC,
    required this.temperatureF,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.windDirection,
    required this.pressure,
    required this.visibility,
    required this.uv,
    required this.cloud,
    required this.isDay,
    required this.chanceOfRain,
    required this.condition,
    required this.icon,
  });
}