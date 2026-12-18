import 'package:flutter/material.dart';
import '../data.dart';
import 'detalle.dart';

Widget escudo(Equipo e, double alto) => Hero(
      tag: e.id,
      child: Image.asset(
        e.escudo,
        height: alto,
        width: alto,
        errorBuilder: (_, __, ___) => Icon(Icons.shield, size: alto, color: Colors.white),
      ),
    );

class Equipos extends StatelessWidget {
  const Equipos({super.key});
  @override
  Widget build(BuildContext context) => GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(12),
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        children: [
          for (final e in equipos)
            GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => Detalle(equipo: e)),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [e.color, tarjeta],
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    escudo(e, 90),
                    const SizedBox(height: 10),
                    Text(e.nombre,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                  ],
                ),
              ),
            ),
        ],
      );
}
