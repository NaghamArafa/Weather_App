import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:weather_app/core/base_response/base_response.dart';
import 'package:weather_app/core/base_state/base_state.dart';
import 'package:weather_app/feature/weather/domain/entity/weather_entity.dart';
import 'package:weather_app/feature/weather/domain/use_case/weather_use_case.dart';
import 'package:weather_app/feature/weather/presentation/view_model/weather_event.dart';
import 'package:weather_app/feature/weather/presentation/view_model/weather_state.dart';

@injectable
class WeatherViewModel extends Cubit<WeatherState> {
  final WeatherUseCase _weatherUseCase;

  WeatherViewModel(this._weatherUseCase) : super(WeatherState());

  Future<void> doIntent(WeatherEvent event) async {
    switch (event) {
      case WeatherInitial():
        _onInit();
        break;
      case WeatherSearch():
        await _getWeather(event);
    }
  }

  void _onInit() {
    emit(const WeatherState());
  }

  Future<void> _getWeather(WeatherSearch event) async {
    String cityName = event.cityName.trim();
    if (cityName.isEmpty) return;

    emit(state.copyWith(weatherState: const BaseState(isLoading: true)));

    final response = await _weatherUseCase.call(cityName);

    if (response is SuccessResponse<WeatherEntity>) {
   emit(   state.copyWith(
        weatherState: BaseState(isLoading: false, data: response.data),
      ));
    } else if (response is ErrorResponse<WeatherEntity>) {
      emit(
        state.copyWith(
          weatherState: BaseState(
            isLoading: false,
            errorMessage: response.errorMessage,
          ),
        ),
      );
    }
  }
}
