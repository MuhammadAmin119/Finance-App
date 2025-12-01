import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiService {
  static Future<Map> getCurrency(int amount) async {
    try {
      final response = await http.get(
        Uri.parse(
          'https://api.frankfurter.app/latest?amount=$amount&from=USD&to=UZS,EUR',
        ),
      );
      if (response.statusCode >= 200 && response.statusCode < 300) {
        print('Malumot togri keldi');
        print(response.body);
        return json.decode(response.body);
      } else {
        print('Xatolik yuz berdi');
        return {};
      }
    } catch (error) {
      print('Xatolik yuz berdi $error');
      return {};
    }
  }
}
