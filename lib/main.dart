import 'package:flutter/material.dart';
import 'data.dart';
import 'screens/competiciones.dart';
import 'screens/equipos.dart';

void main() => runApp(const RLApp());

class RLApp extends StatelessWidget {
  const RLApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'RL Esports',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          colorScheme: ColorScheme.fromSeed(
            seedColor: azul,
            brightness: Brightness.dark,
            primary: azul,
            secondary: naranja,
          ),
          scaffoldBackgroundColor: fondo,
          appBarTheme: const AppBarTheme(
            backgroundColor: fondo,
            centerTitle: true,
            titleTextStyle: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, letterSpacing: 1),
          ),
          bottomNavigationBarTheme: const BottomNavigationBarThemeData(
            backgroundColor: tarjeta,
            selectedItemColor: naranja,
            unselectedItemColor: Colors.white54,
          ),
        ),
        home: const Inicio(),
      );
}

class Inicio extends StatefulWidget {
  const Inicio({super.key});
  @override
  State<Inicio> createState() => _InicioState();
}

class _InicioState extends State<Inicio> {
  int _indice = 0;
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('ROCKET LEAGUE ESPORTS')),
        body: _indice == 0 ? const Competiciones() : const Equipos(),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _indice,
          onTap: (i) => setState(() => _indice = i),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.emoji_events), label: 'Competiciones'),
            BottomNavigationBarItem(icon: Icon(Icons.shield), label: 'Equipos'),
          ],
        ),
      );
}
