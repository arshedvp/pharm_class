import 'dart:convert';

import 'package:flutter/services.dart';

class DiseaseService {

  static Future<List> loadDiseases() async {

    final String response =
        await rootBundle.loadString(
          'assets/data/diseases.json',
        );

    final data = json.decode(response);

    return data;
  }
}