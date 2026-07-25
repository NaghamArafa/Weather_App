import 'package:json_annotation/json_annotation.dart';

part 'weather_model.g.dart';

@JsonSerializable()
class Weather {
  @JsonKey(name: "location")
  final Location? location;
  @JsonKey(name: "current")
  final Current? current;

  Weather ({
    this.location,
    this.current,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return _$WeatherFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$WeatherToJson(this);
  }
}

@JsonSerializable()
class Location {
  @JsonKey(name: "name")
  final String? name;
  @JsonKey(name: "region")
  final String? region;
  @JsonKey(name: "country")
  final String? country;
  @JsonKey(name: "lat")
  final double? lat;
  @JsonKey(name: "lon")
  final double? lon;
  @JsonKey(name: "tz_id")
  final String? tzId;
  @JsonKey(name: "localtime_epoch")
  final int? localtimeEpoch;
  @JsonKey(name: "localtime")
  final String? localtime;

  Location ({
    this.name,
    this.region,
    this.country,
    this.lat,
    this.lon,
    this.tzId,
    this.localtimeEpoch,
    this.localtime,
  });

  factory Location.fromJson(Map<String, dynamic> json) {
    return _$LocationFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$LocationToJson(this);
  }
}

@JsonSerializable()
class Current {
  @JsonKey(name: "last_updated_epoch")
  final int? lastUpdatedEpoch;
  @JsonKey(name: "last_updated")
  final String? lastUpdated;
  @JsonKey(name: "temp_c")
  final double? tempC;
  @JsonKey(name: "temp_f")
  final double? tempF;
  @JsonKey(name: "is_day")
  final int? isDay;
  @JsonKey(name: "condition")
  final Condition? condition;
  @JsonKey(name: "wind_mph")
  final double? windMph;
  @JsonKey(name: "wind_kph")
  final double? windKph;
  @JsonKey(name: "wind_degree")
  final int? windDegree;
  @JsonKey(name: "wind_dir")
  final String? windDir;
  @JsonKey(name: "pressure_mb")
  final double? pressureMb;
  @JsonKey(name: "pressure_in")
  final double? pressureIn;
  @JsonKey(name: "precip_mm")
  final double? precipMm;
  @JsonKey(name: "precip_in")
  final double? precipIn;
  @JsonKey(name: "humidity")
  final int? humidity;
  @JsonKey(name: "cloud")
  final int? cloud;
  @JsonKey(name: "feelslike_c")
  final double? feelslikeC;
  @JsonKey(name: "feelslike_f")
  final double? feelslikeF;
  @JsonKey(name: "windchill_c")
  final double? windchillC;
  @JsonKey(name: "windchill_f")
  final double? windchillF;
  @JsonKey(name: "heatindex_c")
  final double? heatindexC;
  @JsonKey(name: "heatindex_f")
  final double? heatindexF;
  @JsonKey(name: "dewpoint_c")
  final double? dewpointC;
  @JsonKey(name: "dewpoint_f")
  final double? dewpointF;
  @JsonKey(name: "vis_km")
  final double? visKm;
  @JsonKey(name: "vis_miles")
  final double? visMiles;
  @JsonKey(name: "uv")
  final double? uv;
  @JsonKey(name: "gust_mph")
  final double? gustMph;
  @JsonKey(name: "gust_kph")
  final double? gustKph;
  @JsonKey(name: "will_it_rain")
  final int? willItRain;
  @JsonKey(name: "chance_of_rain")
  final int? chanceOfRain;
  @JsonKey(name: "will_it_snow")
  final int? willItSnow;
  @JsonKey(name: "chance_of_snow")
  final int? chanceOfSnow;

  Current ({
    this.lastUpdatedEpoch,
    this.lastUpdated,
    this.tempC,
    this.tempF,
    this.isDay,
    this.condition,
    this.windMph,
    this.windKph,
    this.windDegree,
    this.windDir,
    this.pressureMb,
    this.pressureIn,
    this.precipMm,
    this.precipIn,
    this.humidity,
    this.cloud,
    this.feelslikeC,
    this.feelslikeF,
    this.windchillC,
    this.windchillF,
    this.heatindexC,
    this.heatindexF,
    this.dewpointC,
    this.dewpointF,
    this.visKm,
    this.visMiles,
    this.uv,
    this.gustMph,
    this.gustKph,
    this.willItRain,
    this.chanceOfRain,
    this.willItSnow,
    this.chanceOfSnow,
  });

  factory Current.fromJson(Map<String, dynamic> json) {
    return _$CurrentFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$CurrentToJson(this);
  }
}

@JsonSerializable()
class Condition {
  @JsonKey(name: "text")
  final String? text;
  @JsonKey(name: "icon")
  final String? icon;
  @JsonKey(name: "code")
  final int? code;

  Condition ({
    this.text,
    this.icon,
    this.code,
  });

  factory Condition.fromJson(Map<String, dynamic> json) {
    return _$ConditionFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$ConditionToJson(this);
  }
}


