import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:yahyobekk/Class/Region.dart';
import 'package:http/http.dart' as http;

class Weatherscren extends StatefulWidget {
  const Weatherscren({super.key});

  @override
  State<Weatherscren> createState() => _WeatherscrenState();
}

class _WeatherscrenState extends State<Weatherscren> {

  final List<Region> regions = [
    Region("Tashkent", 41.2995, 69.2401),
    Region("Samrqand", 39.6542, 66.9597),
    Region("Bukhara", 39.7747, 64.4286),
    Region("Andijan", 40.7821, 72.3442),
    Region("Fergana", 40.3894, 71.7843),
    Region("Namangan", 41.0058, 71.6436),
    Region("Jizzah", 40.1158, 67.8422),
    Region("Navoi", 40.0844, 65.3292),
    Region("Khorazim", 41.0055, 60.6333),
    Region("Nukus", 42.4600, 59.6000),
    Region("Kashkadarya", 38.8610, 65.7847),
    Region("Surhandarya", 37.9409, 67.5709),
    Region("Syrdarya", 40.5018, 68.7810),
  ];

  Map<String, dynamic> weatherdata = {};

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadAllWeather();
  }

  Future<void> loadAllWeather() async {
    for (var region in regions) {
      final data = await fetchWeather(region);
      setState(() {
        weatherdata[region.name] = data;
      });
    }
  }

  Future<Map<String, dynamic>> fetchWeather(Region region) async {
    final url = Uri.parse(
        "https://api.open-meteo.com/v1/forecast"
            "?latitude=${region.lat}"
            "&longitude=${region.lon}"
            "&current_weather=true"
    );
    final response = await http.get(url);
    return json.decode(response.body);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Uzbekistan Weather"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: regions.map((region) {
            final data = weatherdata[region.name];

            if (data == null) {
              return const ListTile(
                title: Text("Loading..."),
                trailing: CircularProgressIndicator(),
              );
            }

            final weather = data["current_weather"];
            final temp = weather["temperature"];
            final wind = weather["windspeed"];

            return GestureDetector(
              onTap: () {
                print("${region.name} card tapped");
              },
              child: Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: const Icon(Icons.cloud),
                  title: Text(region.name),
                  subtitle: Text("Wind: $wind km/h"),
                  trailing: Text(
                    "$temp°C",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}