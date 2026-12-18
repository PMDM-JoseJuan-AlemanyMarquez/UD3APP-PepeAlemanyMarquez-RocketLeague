import 'package:flutter/material.dart';
import '../data.dart';
import 'video.dart';

class Competiciones extends StatelessWidget {
  const Competiciones({super.key});
  @override
  Widget build(BuildContext context) => ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: partidos.length,
        itemBuilder: (context, i) {
          final p = partidos[i];
          return GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => VideoScreen(partido: p)),
            ),
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: tarjeta,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: azul.withValues(alpha: 0.4)),
              ),
              child: Column(
                children: [
                  Text(p.competicion, style: const TextStyle(color: azul, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Text(p.local, textAlign: TextAlign.center,
                            style: const TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(color: naranja, borderRadius: BorderRadius.circular(10)),
                        child: Text(p.marcador,
                            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
                      ),
                      Expanded(
                        child: Text(p.visitante, textAlign: TextAlign.center,
                            style: const TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.play_circle, color: naranja, size: 20),
                      const SizedBox(width: 6),
                      Text('Ver vídeo  ·  ${p.fecha}', style: const TextStyle(color: Colors.white60)),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      );
}
