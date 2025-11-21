import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../modelo/ciudad_favorita_modelo.dart';

class FavoritosFuenteLocal {
  final String _claveCiudades = 'ciudades_favoritas';

  // Guardar ciudad en una lista de SharedPreferences
  Future<void> guardarCiudad(CiudadFavoritaModelo ciudad) async {
    final prefs = await SharedPreferences.getInstance();

    final ciudadesJson = prefs.getString(_claveCiudades);

    List<Map<String, dynamic>> listaCiudades = [];
    if (ciudadesJson != null) {
      List<dynamic> ciudadesDecodificadas = jsonDecode(ciudadesJson);
      listaCiudades = List<Map<String, dynamic>>.from(ciudadesDecodificadas);
    }

    final nombreNorm = ciudad.nombre.trim().toLowerCase();

    final yaExiste = listaCiudades.any(
      (c) => (c['nombre'] as String).trim().toLowerCase() == nombreNorm,
    );

    if (!yaExiste && nombreNorm.isNotEmpty) {
      listaCiudades.add(ciudad.toMap());
      final nuevaListaJson = jsonEncode(listaCiudades);
      await prefs.setString(_claveCiudades, nuevaListaJson);
    }
  }

  Future<List<CiudadFavoritaModelo>> obtenerCiudades() async {
    final prefs = await SharedPreferences.getInstance();

    final ciudadesJson = prefs.getString(_claveCiudades);

    if (ciudadesJson != null) {
      List<dynamic> ciudadesDecodificadas = jsonDecode(ciudadesJson);

      return ciudadesDecodificadas
          .map((ciudad) => CiudadFavoritaModelo.fromMap(ciudad))
          .toList();
    }

    return [];
  }

  Future<void> eliminarCiudad(String nombreCiudad) async {
    final prefs = await SharedPreferences.getInstance();

    final ciudadesJson = prefs.getString(_claveCiudades);
    if (ciudadesJson == null) return;

    List<dynamic> ciudadesDecodificadas = jsonDecode(ciudadesJson);
    List<Map<String, dynamic>> listaCiudades =
        List<Map<String, dynamic>>.from(ciudadesDecodificadas);

    final nombreNorm = nombreCiudad.trim().toLowerCase();

    listaCiudades.removeWhere(
      (c) => (c['nombre'] as String).trim().toLowerCase() == nombreNorm,
    );

    final nuevaListaJson = jsonEncode(listaCiudades);
    await prefs.setString(_claveCiudades, nuevaListaJson);
  }
}
