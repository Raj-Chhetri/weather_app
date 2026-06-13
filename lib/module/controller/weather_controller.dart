import 'package:get/get.dart';
import 'package:weather_app/module/model/forecast.dart';
import 'package:weather_app/module/model/weather.dart';
import 'package:weather_app/module/service/weather_service.dart';

class WeatherController extends GetxController{
  WeatherService service = WeatherService();

  final weather = Rxn<Weather>();
  final forecasts = <Forecast>[].obs;

  var isLoading = false.obs;
  var error =''.obs;

  Future searchWeather(String cityName) async{
    try {
      isLoading.value = true;
      error.value = '';

      final results = await Future.wait([
        service.getWeather(cityName), // 3
        service.getForecast(cityName) // 2
      ]);

      weather.value = results[0] as Weather;
      forecasts.value = results[1] as List<Forecast>;

    } catch(e){
      error.value = e.toString();
      print(error.value);
    }finally{
      isLoading.value = false;
    }
  }
}