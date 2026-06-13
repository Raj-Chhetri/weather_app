import 'package:flutter/material.dart';
import 'package:weather_app/module/controller/weather_controller.dart';
import 'package:get/get.dart';

class ForecastPage extends StatelessWidget {
  final WeatherController controller = Get.find<WeatherController>();

  ForecastPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Forecast"),
        centerTitle: true,
      ),

      body: Obx((){
        if(controller.isLoading.value){
          return LinearProgressIndicator();
        }
          
        if(controller.error.value.isNotEmpty){
          return Text(controller.error.value);
        }

        if(controller.forecasts.isEmpty){
          return Text("No Data Available");
        }

        return ListView.builder(
          itemCount: controller.forecasts.length,
          itemBuilder: (context, index) {
            final forecast = controller.forecasts[index];
            return Card(
              child: Column(
                children: [
                  Text(forecast.date.toString()),

                  Text("${forecast.temperature}"),

                  Text(forecast.condition)
                ],
              ),
            );
          },
        );
      }),
    );
  }
}