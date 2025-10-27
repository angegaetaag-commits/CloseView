import 'package:flutter/material.dart';
import '../widgets/barra_navegacion.dart';

class PantallaDescripcion extends StatelessWidget {
  final String descripcion =
      'Persona a 3 metros a la izquierda avanzando; '
      'perro pequeño acercándose por delante; silla a la derecha. '
      'Precaución: objeto cercano a 1.2 m.';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Descripción')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Text(
            descripcion,
            style: TextStyle(fontSize: 18),
            textAlign: TextAlign.center,
          ),
        ),
      ),
      bottomNavigationBar: construirBarraNavegacion(context, 0),
    );
  }
}
