class CiudadFavoritaModelo {
  final String nombre;

  CiudadFavoritaModelo({required this.nombre});

  Map<String, dynamic> toMap() {
    return {
      'nombre': nombre,
    };
  }

  factory CiudadFavoritaModelo.fromMap(Map<String, dynamic> map) {
    return CiudadFavoritaModelo(
      nombre: map['nombre'] ?? '',
    );
  }
}
