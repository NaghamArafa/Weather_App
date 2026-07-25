import 'package:injectable/injectable.dart';
import 'package:weather_app/core/base_response/base_response.dart';
 import 'package:weather_app/feature/weather/domain/entity/weather_entity.dart';
import 'package:weather_app/feature/weather/domain/repo/weather_repo_contract.dart';

@injectable
class WeatherUseCase {
  final WeatherRepoContract _weatherRepo;

  WeatherUseCase(this._weatherRepo);

  Future<BaseResponse<WeatherEntity>> call(String city) {

    return _weatherRepo.getWeatherData(city);
  }
}
