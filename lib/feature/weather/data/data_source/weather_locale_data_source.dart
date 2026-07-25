import 'package:hive_ce/hive_ce.dart';
import 'package:injectable/injectable.dart';
import 'package:weather_app/feature/weather/data/model/weather_model.dart';

@LazySingleton()

class WeatherLocalDataSource {
  final Box<Weather> box;

  WeatherLocalDataSource(this.box);

  Future<void> saveWeather(Weather weather) async {
    await box.add(weather);
  }

  List<Weather> getHistory() {
    return box.values.toList().reversed.toList();
  }
}
