
import 'package:equatable/equatable.dart';
import 'package:weather_app/core/base_state/base_state.dart';
import 'package:weather_app/feature/weather/domain/entity/weather_entity.dart';

class WeatherState extends Equatable {
  final BaseState<WeatherEntity>? weatherState;

  const WeatherState({this.weatherState});

  WeatherState copyWith({BaseState<WeatherEntity>? weatherState}) {
    return WeatherState(weatherState: weatherState ?? this.weatherState);
  }

  @override
  List<Object?> get props => [weatherState];
}
