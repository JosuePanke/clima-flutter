import 'package:flutter_bloc/flutter_bloc.dart';
import '../modelo/clima_modelo.dart';
import '../data/clima_repositorio.dart';

class CubitClima extends Cubit<EstadoClima> {
  final ClimaRepositorio repository;

  CubitClima(this.repository) : super(EstadoClima());

  void obtenerClima(String ciudad) async {
    emit(EstadoClima(ciudad: ciudad, estaCargando: true));

    try {
      final temp = await repository.getWeather(ciudad);
      emit(EstadoClima(
        ciudad: ciudad,
        temperatura: temp,
        estaCargando: false,
      ));
    } catch (e) {
      emit(EstadoClima(
        ciudad: ciudad,
        estaCargando: false,
        error: e.toString(),
      ));
    }
  }
}
