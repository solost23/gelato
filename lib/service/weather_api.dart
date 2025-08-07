import 'dart:convert'; 
import 'package:http/http.dart' as http; 

class WeatherApi {
  static const String _apiKey = "2719a54edc7a7fe798e3100b37d4f8f4";
  static const String _baseUrl = "https://api.openweathermap.org/data/2.5/weather"; 

  static Future<Map<String, dynamic>> fetchWeather(String city) async {
    final uri = Uri.parse('$_baseUrl?q=$city&appid=$_apiKey&units=metric'); 
    final resp = await http.get(
      Uri.parse('$_baseUrl?q=$city&appid=$_apiKey&units=metric'), 
    ); 

    if (resp.statusCode != 200) {
      throw Exception('Failed to load weather'); 
    }

    return jsonDecode(resp.body); 
  }
}
