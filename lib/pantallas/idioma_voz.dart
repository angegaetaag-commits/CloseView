import 'package:flutter/material.dart';
import '../widgets/barra_navegacion.dart';

class PantallaIdiomaVoz extends StatelessWidget {
  final List<String> sugeridos = [
    'Español (Latino) – Recomendado - Actual',
    'Español (España) – Alta claridad',
    'English (US) – High clarity',
  ];

  final List<String> todosIdiomas = [
    'English (UK)',
    'Français (FR)',
    'Português (BR)',
    'Deutsch (DE)',
    'Nederlands (NL)',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Idioma de voz')),
      body: ListView(
        padding: const EdgeInsets.all(20.0),
        children: [
          Text('Sugeridos', style: Theme.of(context).textTheme.titleLarge),
          ...sugeridos.map((idioma) => ListTile(title: Text(idioma))),
          SizedBox(height: 20),
          Text(
            'Todos los idiomas',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          ...todosIdiomas.map((idioma) => ListTile(title: Text(idioma))),
          SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              OutlinedButton(onPressed: () {}, child: Text('Cancelar')),
              ElevatedButton(onPressed: () {}, child: Text('Guardar')),
            ],
          ),
        ],
      ),
      bottomNavigationBar: construirBarraNavegacion(context, 1),
    );
  }
}
