import 'package:flutter/material.dart';
import '../widgets/barra_navegacion.dart';

class PantallaConfiguracionAvanzada extends StatelessWidget {
  Widget tituloSeccion(String texto) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 10.0),
    child: Text(
      texto,
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    ),
  );

  Widget elementoConfiguracion(String etiqueta, String valor) =>
      ListTile(title: Text(etiqueta), trailing: Text(valor));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Configuración')),
      body: ListView(
        padding: const EdgeInsets.all(20.0),
        children: [
          tituloSeccion('Voz / TTS'),
          elementoConfiguracion('Idioma de voz', 'Español (Latino)'),
          elementoConfiguracion('Velocidad de la voz', 'Media'),
          elementoConfiguracion('Volumen de la voz', 'Media'),
          elementoConfiguracion('Estilo de voz', 'Clara'),
          Divider(),

          tituloSeccion('Activación por voz'),
          elementoConfiguracion('Activar por voz', 'Sí'),
          elementoConfiguracion('Sensibilidad de activación', 'Media'),
          elementoConfiguracion('Comando de activación', 'Personalizado'),
          Divider(),

          tituloSeccion('Detección / IA'),
          elementoConfiguracion('Sensibilidad de objetos', 'Alta'),
          elementoConfiguracion('Mostrar objetos en pantalla', 'Sí'),
          elementoConfiguracion('Etiquetas de objetos', 'Sí'),
          Divider(),

          tituloSeccion('Procesado y almacenamiento'),
          elementoConfiguracion('Guardar datos de voz', 'No'),
          elementoConfiguracion('Sincronización con la nube', 'Sí'),
          Divider(),

          tituloSeccion('Opciones avanzadas'),
          ListTile(title: Text('Tema de la app: Sistema')),
          ListTile(title: Text('Reiniciar configuración')),
          ListTile(title: Text('Tutorial de configuración')),
        ],
      ),
      bottomNavigationBar: construirBarraNavegacion(context, 1),
    );
  }
}
