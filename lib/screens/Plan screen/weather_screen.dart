// ignore_for_file: prefer_typing_uninitialized_variables, non_constant_identifier_names, unnecessary_import, unused_import

import 'package:darshannepal/consts/colors.dart';
import 'package:darshannepal/model/weather_model.dart';
import 'package:darshannepal/services/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

class WeatherHome extends StatefulWidget {
  const WeatherHome({super.key});

  @override
  State<WeatherHome> createState() => _WeatherHomeState();
}

class _WeatherHomeState extends State<WeatherHome> {
  late WeatherData weatherInfo;
  bool isLoading = false;
  myWeather() {
    isLoading = false;
    WeatherServices().fetchWeather().then((value) {
      setState(() {
        weatherInfo = value!;
        isLoading = true;
      });
    });
  }

  @override
  void initState() {
    weatherInfo = WeatherData(
      name: '',
      temperature: Temperature(current: 0.0),
      humidity: 0,
      wind: Wind(speed: 0.0),
      maxTemperature: 0,
      minTemperature: 0,
      pressure: 0,
      seaLevel: 0,
      weather: [],
    );
    myWeather();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    String formattedDate =
        DateFormat('EEEE d, MMMM yyyy').format(DateTime.now());
    String formattedTime = DateFormat('hh:mm a').format(DateTime.now());
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 77, 81, 194),
      appBar: AppBar(
        title: const Text('Weather'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: isLoading
                    ? WeatherDetail(
                        weather: weatherInfo,
                        formattedDate: formattedDate,
                        formattedTime: formattedTime,
                      )
                    : const CircularProgressIndicator(
                        color: Colors.white,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WeatherDetail extends StatelessWidget {
  final WeatherData weather;
  final String formattedDate;
  final String formattedTime;
  const WeatherDetail({
    super.key,
    required this.weather,
    required this.formattedDate,
    required this.formattedTime,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // for current address name
        Text(
          weather.name,
          style: const TextStyle(
            fontSize: 25,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        // for current temperature of my location
        Text(
          "${weather.temperature.current.toStringAsFixed(2)}°C",
          style: const TextStyle(
            fontSize: 40,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        // fpr weather condition
        if (weather.weather.isNotEmpty)
          Text(
            weather.weather[0].main,
            style: const TextStyle(
              fontSize: 20,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        const SizedBox(height: 30),
        // for current date and time
        Text(
          formattedDate,
          style: const TextStyle(
            fontSize: 18,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          formattedTime,
          style: const TextStyle(
            fontSize: 18,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 30),
        Container(
          height: 200,
          width: 200,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/cloudy.png"),
            ),
          ),
        ),
        const SizedBox(height: 30),

        Container(
          height: 250,
          margin: const EdgeInsets.all(12),
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.deepPurple,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.deepPurple.withOpacity(0.3),
                blurRadius: 12,
                spreadRadius: 2,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildInfoColumn(
                    icon: Icons.wind_power,
                    color: Colors.white,
                    title: "Wind",
                    value: "${weather.wind.speed}km/h",
                  ),
                  _buildInfoColumn(
                    icon: Icons.sunny,
                    color: Colors.white,
                    title: "Max",
                    value: "${weather.maxTemperature.toStringAsFixed(2)}°C",
                  ),
                  _buildInfoColumn(
                    icon: Icons.wind_power,
                    color: Colors.white,
                    title: "Min",
                    value: "${weather.minTemperature.toStringAsFixed(2)}°C",
                  ),
                ],
              ),
              const Divider(color: Colors.white54, thickness: 1),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildInfoColumn(
                    icon: Icons.water_drop,
                    color: Colors.amber,
                    title: "Humidity",
                    value: "${weather.humidity}%",
                  ),
                  _buildInfoColumn(
                    icon: Icons.air,
                    color: Colors.amber,
                    title: "Pressure",
                    value: "${weather.pressure}hPa",
                  ),
                  _buildInfoColumn(
                    icon: Icons.leaderboard,
                    color: Colors.amber,
                    title: "Sea-Level",
                    value: "${weather.seaLevel}m",
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

Column weatherInfoCard({required String title, required String value}) {
  return Column(
    children: [
      Text(
        value,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
          fontSize: 18,
        ),
      ),
      Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
          fontSize: 16,
        ),
      )
    ],
  );
}

Widget _buildInfoColumn({
  required IconData icon,
  required Color color,
  required String title,
  required String value,
}) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(icon, color: color),
      const SizedBox(height: 6),
      weatherInfoCard(title: title, value: value),
    ],
  );
}
