import 'dart:convert';
import 'package:flutter/services.dart';

class CityService {
  static List<String>? _cities;

  static Future<void> loadCities() async {
    if (_cities != null) return;
    try {
      final String response = await rootBundle.loadString('assets/tamilnadu_cities.json');
      final data = await json.decode(response);
      _cities = List<String>.from(data);
    } catch (e) {
      _cities = [];
    }
  }

  static List<String> getSuggestions(String query) {
    if (_cities == null) return [];
    List<String> matches = [];
    matches.addAll(_cities!);
    matches.retainWhere((city) => city.toLowerCase().contains(query.toLowerCase()));
    return matches;
  }
}
