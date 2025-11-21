import 'dart:convert';
import 'package:http/http.dart' as http;

//Data Provider
class ClimaServicio {
  static const String apiKey = '06d231829dff207ff309f4c129ae62ca';
  static const String baseUrl =
      'https://api.openweathermap.org/data/2.5/weather';

  Future<double> obtenerClima(String city) async {
    final response = await http.get(
      Uri.parse('$baseUrl?q=$city&appid=$apiKey&units=metric'),
    );

    if (response.statusCode == 200) {
      //verificar si todo esta OK
      final data = jsonDecode(response.body);
      return data['main']['temp'].toDouble();
    } else {
      throw Exception('Error al obtener el clima: ${response.reasonPhrase}');
    }
  }
}
