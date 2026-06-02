import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:spotfy/ui/loading.dart';
import 'package:spotfy/ui/choosemode.dart'; // Assumindo que 'modos.dart' é 'choosemode.dart'

void main(){
  runApp(
    DevicePreview(builder: (context) => const App()) // Adicionado 'const' para o widget App
  );
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      useInheritedMediaQuery: true, // Necessário para DevicePreview
      locale: DevicePreview.locale(context), // Necessário para DevicePreview
      builder: DevicePreview.appBuilder, // Necessário para DevicePreview
      theme: ThemeData.light(), // Exemplo de tema, pode ser ajustado
      darkTheme: ThemeData.dark(), // Exemplo de tema escuro, pode ser ajustado
      home: const Carregamento(),
    );
  }
}