import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import 'package:weather_app/feature/weather/data/model/weather_model.dart';
part 'api_client.g.dart';
@lazySingleton
@RestApi()
@injectable
abstract class ApiClient {
  @factoryMethod
  factory ApiClient(@Named("PrimaryDio") Dio dio) = _ApiClient;

  @GET("")
  Future<Weather> getWeatherData(
      @Query("q") String city,
      );

}
