import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:weather_app/module/controller/weather_controller.dart';
import 'package:weather_app/module/views/forecast_page.dart';

// ignore: must_be_immutable
class HomePage extends StatelessWidget {

  TextEditingController searchController = TextEditingController();
  WeatherController controller = Get.put(WeatherController());
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: false,
      appBar: AppBar(
        title: Text("Weather"),
        centerTitle: true,
        backgroundColor: Colors.teal.withAlpha(100),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: searchController,
                      onSubmitted: (value) async{
                        await controller.searchWeather(searchController.text);
                      },
                      decoration: InputDecoration(
                        hintText: "Search a City"
                      ),
                    )
                  ),
          
                  Card(
                    color: Colors.grey.shade300,
                    child: IconButton(
                      onPressed: () async{
                        await controller.searchWeather(searchController.text);
                      }, 
                      icon: Icon(Icons.search)),
                  )
                ],
              ),
          
              Gap(20),
          
              Row(
                children: [
                  Expanded(
                    child: Obx((){
                      if(controller.isLoading.value){
                        return LinearProgressIndicator();
                      }
          
                      if(controller.error.value.isNotEmpty){
                        return Text(controller.error.value);
                      }
          
                      if(controller.weather.value == null){
                        return Text("Search a City");
                      }
          
                      return Card(
                      child: Column(
                        children: [
                          Text(controller.weather.value!.cityName),
                    
                          Text("${controller.weather.value!.temperature}"),
                    
                          Text(controller.weather.value!.condition)
                        ],
                      ),
                    );
                    })
                  )
                ],
              ),

              Gap(20),

              FilledButton(
                onPressed: (){
                  Get.to(() => ForecastPage());
                }, 
                child: Text("See Forecast")
              )
            ],
          ),
        ),
      ),
    );
  }
}