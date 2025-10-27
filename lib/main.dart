import 'package:flutter/material.dart';
import 'pantallas/asistente.dart';

void main() => runApp(CloseViewApp());

class CloseViewApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CloseView',
      theme: ThemeData.dark(),
      home: PantallaAsistente(),
    );
  }
}
