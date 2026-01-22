// ignore_for_file: avoid_print

import 'dart:convert';

import 'package:darshannepal/model/weather_model.dart';
import 'package:http/http.dart' as http;
//import 'package:weather_app/Model/weather_model.dart';

class WeatherServices {
  fetchWeather() async {
    final response = await http.get(
      Uri.parse(
          "https://api.openweathermap.org/data/2.5/weather?lat=27.7033&lon=85.4324&appid=8491f57d72f60784fba8cc817336f82b"),
    );
    // now we can cange latitude and longitude and let's see how it perfrom.
    try {
      if (response.statusCode == 200) {
        var json = jsonDecode(response.body);
        return WeatherData.fromJson(json);
      } else {
        throw Exception('Failed to load Weather data');
      }
    } catch (e) {
      print(e.toString());
    }
  }
}
