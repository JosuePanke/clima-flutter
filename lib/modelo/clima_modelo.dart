//modelo
class EstadoClima {
  final String ciudad;
  final double temperatura;
  final bool estaCargando;
  final String? error;

  EstadoClima(
      {this.ciudad = '',
      this.temperatura = 0.0,
      this.estaCargando = false,
      this.error});
}
