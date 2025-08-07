import 'package:gelato/screen/index_screen.dart';
import 'package:flutter/material.dart'; 
import 'package:provider/provider.dart'; 
import 'package:gelato/screen/home_screen.dart'; 
import 'package:gelato/utils/storage_util.dart'; 

void main() async {
  // init
  WidgetsFlutterBinding.ensureInitialized(); 
  await StorageUtil.init(); 

  runApp(
    ChangeNotifierProvider(
      create: (context) => WeatherProvider(),
      child: const IceCreamApp(), 
    ), 
  ); 
}

class IceCreamApp extends StatelessWidget {
  const IceCreamApp({super.key}); 

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ice cream',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const IndexScreen(), 
    ); 
  }
}
