import 'package:dio/dio.dart';
import 'package:weather_app/module/model/forecast.dart';
import 'package:weather_app/module/model/weather.dart';

class WeatherService {
  final Dio dio = Dio();

  Future<Weather> getWeather(String cityName) async{
    Response response = await dio.get("https://api.openweathermap.org/data/2.5/weather",
    queryParameters: {
      "q": cityName,
      "appid": "c32b27fcb58e0b4a306f48277f3f0bee",
      "units": "metric"
    });

    var json = response.data;

    return Weather.fromJson(json);
  }

  Future<List<Forecast>> getForecast(String cityName) async{
    Response response = await dio.get("https://api.openweathermap.org/data/2.5/forecast",
    queryParameters: {
      "q": cityName,
      "appid": "c32b27fcb58e0b4a306f48277f3f0bee",
      "units": "metric"
    });

    var forecastList = response.data["list"];

    return forecastList.map<Forecast>((json) => Forecast.fromJson(json)).toList();
  }
}