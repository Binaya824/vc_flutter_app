import 'dart:convert';
import 'package:flutter/services.dart';

class ConfigLoader {
  Future<Map<String, dynamic>> loadConfig() async {
    final jsonString = await rootBundle.loadString('assets/config.json');
    return json.decode(jsonString);
  }
}
