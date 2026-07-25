import 'package:injectable/injectable.dart';
import 'package:weather_app/core/base_response/base_response.dart';
import 'package:weather_app/core/helpers/api_execution_mixin.dart';
 import 'package:weather_app/feature/weather/data/data_source/weather_remote_data_source.dart';
import 'package:weather_app/feature/weather/data/mapper/weather_mapper.dart';
import 'package:weather_app/feature/weather/data/model/weather_model.dart';
import 'package:weather_app/feature/weather/domain/entity/weather_entity.dart';
import 'package:weather_app/feature/weather/domain/repo/weather_repo_contract.dart';

@Injectable(as: WeatherRepoContract)
class WeatherRepoImpl with ApiExecutionMixin implements WeatherRepoContract {
  final WeatherRemoteDataSource _remoteDataSource;

  WeatherRepoImpl(this._remoteDataSource,);

  @override
  Future<BaseResponse<WeatherEntity>> getWeatherData(String cityName) async {
    final response = await execute<Weather, WeatherEntity>(
      action: ()async { _remoteDataSource.getWeatherData(cityName);
      final model = await _remoteDataSource.getWeatherData(cityName);


      return model;
        },
      mapper: (data) => data.toEntity(),
    );

    return response;
  }


}
