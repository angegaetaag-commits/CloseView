import 'package:flutter/material.dart';
import '../widgets/barra_navegacion.dart';

class PantallaAsistente extends StatelessWidget {
  final bool escuchando = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('CloseView')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Asistente', style: Theme.of(context).textTheme.titleLarge),
            SizedBox(height: 10),
            Text('Di "CloseView, describe"', style: TextStyle(fontSize: 18)),
            SizedBox(height: 20),
            if (escuchando)
              Text('🟢 Escuchando...', style: TextStyle(color: Colors.green)),
            SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: () {}, child: Text('Activar')),
                ElevatedButton(onPressed: () {}, child: Text('Repetir')),
                ElevatedButton(onPressed: () {}, child: Text('Capturar')),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: construirBarraNavegacion(context, 0),
    );
  }
}
