import 'package:flutter/material.dart';
import '../service/weather_service.dart';
import '../models/weather_models.dart';
import 'package:lottie/lottie.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {

  //apikey
  final _weatherService = WeatherService('api_key_here');
  Weather? _weather;
  //fetch weather
  _fetchWeather() async {
    //get current city
    String cityName = await _weatherService.getCurrentCity();

    //get weather for city
    try {
      // final weather = await _weatherService.getWeather(cityName);
      final weather = await _weatherService.getWeather("Karawang,ID");
      setState(() {
        _weather = weather;
      });
    }

    //any error
    catch (e) {
      print(e);
    }
  }

  //weather animation
  String getWeatherAnimation(String? mainCondition) {
    if (mainCondition == null) return 'assets/sunny.json';//default to sunny animation

    switch (mainCondition.toLowerCase()){
      case 'clouds':
      case 'mist':
      case 'smoke':
      case 'haze':
      case 'fog':
        return 'assets/cloud.json';
      case 'rain':
      case 'drizzle':
      case 'shower rain':
        return 'assets/rain.json';
      case 'thunderstorm':
        return 'assets/thunder.json';
      case 'clear':
        return 'assets/sunny.json';
      default:
        return 'assets/sunny.json'; //default to sunny animation
    };
  }



 //init state
  @override
  void initState() {
    super.initState();

    //fetch weather on start 
    _fetchWeather();
  }


  @override
  Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: Colors.grey[800],
    body: Center(
      child: SingleChildScrollView( // ✅ biar aman kalau overflow
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // City name
            Text(
              _weather?.cityName ?? "Loading city...",
              style: const TextStyle(fontSize: 24, color: Colors.white),
            ),

            const SizedBox(height: 20),

            // Animation
            if (_weather != null)
              Lottie.asset(
                getWeatherAnimation(_weather?.mainCondition),
                height: 200, // ✅ atur tinggi biar pas
              ),

            const SizedBox(height: 20),

            // Temperature
            Text(
              _weather != null ? '${_weather?.temperature.round()}°C' : '',
              style: const TextStyle(fontSize: 32, color: Colors.white),
            ),

            const SizedBox(height: 10),

            // Weather condition
            Text(
              _weather?.mainCondition ?? "",
              style: const TextStyle(fontSize: 20, color: Colors.white70),
            ),
          ],
        ),
      ),
    ),
  );
}

  // Widget build(BuildContext context) {
  //   return Scaffold(
  //     backgroundColor: Colors.grey[800],
  //     body: Center(
  //       child: Column(
  //         mainAxisAlignment: MainAxisAlignment.center,
  //         children: [
  //           //city name
  //           Text(_weather?.cityName ?? "loading city..."),

  //           //animation
  //           Lottie.asset(getWeatherAnimation(_weather?.mainCondition)),

  //           //temperature
  //           Text('${_weather?.temperature.round()}°C'),

  //           //weather condition
  //           Text(_weather?.mainCondition ?? ""),
  //         ],
  //       ),
  //     ),
  //   );
  // }
}