import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/cumple_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Configurar orientación vertical
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) {
    runApp(const CumpleApp());
  });
}

class CumpleApp extends StatelessWidget {
  const CumpleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Feliz Cumpleaños Mi Amor',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.pink,
        fontFamily: 'Roboto',
      ),
      home: const CumpleScreen(),
    );
  }
}
