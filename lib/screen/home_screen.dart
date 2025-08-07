import 'package:gelato/screen/video_screen.dart';
import 'package:flutter/material.dart'; 
import 'package:provider/provider.dart'; 
import 'package:gelato/model/weather.dart'; 
import 'package:gelato/service/weather_api.dart'; 


class WeatherProvider with ChangeNotifier {
  Weather? _weather; 
  Weather? get weather => _weather; 

  Future<void> fetchWeather(String city) async {
    final data = await WeatherApi.fetchWeather(city); 
    _weather = Weather.fromJson(data); 
    notifyListeners(); 
  }
}

class HomeScreen extends StatelessWidget { 
  const HomeScreen({super.key}); 

  @override
  Widget build(BuildContext context) {
    final weatherProvider = Provider.of<WeatherProvider>(context); 
    return Scaffold( 
      appBar: AppBar(title: const Text('Weather App')), 
      body: Stack(
        children: <Widget>[
          // 背景图 
          Image.asset(
            "assets/images/home_background.webp",
            fit: BoxFit.cover,
            width: double.infinity, // 宽度填满
            height: double.infinity,
          ), 
          Center( 
            child: Column( 
              children: [ 
                ElevatedButton( 
                  onPressed: () => weatherProvider.fetchWeather('Beijing'), 
                  child: const Text('Get Weather'), 
                ), 
                if (weatherProvider.weather != null) 
                  Text("${weatherProvider.weather!.temperature}°C"), 
                
                // 视频
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const VideoScreen(
                          url: 'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
                          title: '演示视频',
                        ),
                      ),
                    );
                  },
                  child: const Text('播放视频'),
                ),
              ], 
            ), 
          ), 
        ]
      )
    ); 
  }
}
