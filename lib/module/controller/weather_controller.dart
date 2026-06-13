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

      weather.value = await service.getWeather(cityName);
      forecasts.value = await service.getForecast(cityName);
    } catch(e){
      error.value = e.toString();
      print(error.value);
    }finally{
      isLoading.value = false;
    }
  }
}