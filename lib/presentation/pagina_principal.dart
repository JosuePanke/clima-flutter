import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../logica/clima_cubit.dart';
import '../data/favoritos_fuente_local.dart';
import '../modelo/ciudad_favorita_modelo.dart';
import '../modelo/clima_modelo.dart';

class PaginaPresentacion extends StatefulWidget {
  const PaginaPresentacion({super.key});

  @override
  State<PaginaPresentacion> createState() => _PaginaPresentacionState();
}

class _PaginaPresentacionState extends State<PaginaPresentacion> {
  final TextEditingController _ctrlCiudad = TextEditingController();
  final FavoritosFuenteLocal _favoritosLocal = FavoritosFuenteLocal();

  List<CiudadFavoritaModelo> favoritas = [];

  @override
  void initState() {
    super.initState();
    cargarFavoritas();
  }

  void cargarFavoritas() async {
    final lista = await _favoritosLocal.obtenerCiudades();
    setState(() {
      favoritas = lista;
    });
  }

  void guardarEnFavoritos(String ciudad) async {
    await _favoritosLocal.guardarCiudad(CiudadFavoritaModelo(nombre: ciudad));
    cargarFavoritas();
  }

  void eliminarFavorito(String ciudad) async {
    await _favoritosLocal.eliminarCiudad(ciudad);
    cargarFavoritas();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CubitClima>();

    return Scaffold(
      appBar: AppBar(title: const Text("App de Clima")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text("Ingresa la Ciudad"),
            TextField(
              controller: _ctrlCiudad,
              decoration:
                  const InputDecoration(hintText: "quito, guayaquil..."),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => cubit.obtenerClima(_ctrlCiudad.text),
              child: const Text("Consultar Clima"),
            ),
            const SizedBox(height: 16),
            BlocBuilder<CubitClima, EstadoClima>(
              builder: (context, state) {
                if (state.estaCargando) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state.error != null) {
                  return Text(
                    state.error!,
                    style: const TextStyle(color: Colors.red),
                  );
                }

                if (state.ciudad.isEmpty) return const SizedBox();

                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        Text(
                          "Ciudad: ${state.ciudad}",
                          style: const TextStyle(fontSize: 18),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          "${state.temperatura.toStringAsFixed(1)} °C",
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: () => guardarEnFavoritos(state.ciudad),
                          child: const Text("Guardar en Favoritos"),
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
            const Divider(),
            const SizedBox(height: 6),
            const Text(
              "🌤️ Ciudades Favoritas",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: favoritas.length,
                itemBuilder: (context, i) {
                  final ciudad = favoritas[i].nombre;

                  return Card(
                    child: ListTile(
                      title: Text(ciudad),
                      onTap: () {
                        _ctrlCiudad.text = ciudad;
                        cubit.obtenerClima(ciudad);
                      },
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => eliminarFavorito(ciudad),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
