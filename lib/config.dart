import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';

class AppConfig {
  final secretApiKey = MySecrets();

  Future<String> get apiKey => secretApiKey.getApiKey();
  static String baseUrl = "https://newsapi.org/v2";
}

class MySecrets {
  Future<String> getApiKey() async {
    // final myFile = File("/home/sharath/Documents/roughFlutter/news_reader/lib/secrets.json");
    final jsonStr = await rootBundle.loadString('assets/secrets.json');;
    final Map<String, dynamic> data = jsonDecode(jsonStr);
    final apiKey = data["apiKey"];
    return apiKey;
  }
}

// void main() async {
//   final appConfig = AppConfig();
//   final key = await appConfig.apiKey;
//   print(key);
//   // print('CWD: ${Directory.current.path}');
// }
