import 'package:flutter/material.dart';
import '../data.dart';
import 'equipos.dart';

class Detalle extends StatelessWidget {
  final Equipo equipo;
  const Detalle({super.key, required this.equipo});

  Widget titulo(String t) => Padding(
        padding: const EdgeInsets.only(top: 22, bottom: 8),
        child: Text(t, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
      );

  @override
  Widget build(BuildContext context) {
    final e = equipo;
    return Scaffold(
      appBar: AppBar(title: Text(e.nombre), backgroundColor: e.color),
      body: ListView(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [e.color, fondo],
              ),
            ),
            child: Column(
              children: [
                escudo(e, 130),
                const SizedBox(height: 8),
                Text(e.region, style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                titulo('Plantilla 2026'),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final j in e.plantilla)
                      Chip(
                        avatar: const Icon(Icons.person, size: 18),
                        label: Text(j),
                        backgroundColor: tarjeta,
                        side: BorderSide(color: e.color),
                      ),
                  ],
                ),
                titulo('Trofeos'),
                for (final trofeo in e.trofeos)
                  Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: tarjeta,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.emoji_events, color: Colors.amber, size: 26),
                        const SizedBox(width: 12),
                        Expanded(child: Text(trofeo, style: const TextStyle(fontWeight: FontWeight.bold))),
                      ],
                    ),
                  ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
