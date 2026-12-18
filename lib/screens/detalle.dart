import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import '../data.dart';
import 'equipos.dart';

class Detalle extends StatefulWidget {
  final Equipo equipo;
  const Detalle({super.key, required this.equipo});
  @override
  State<Detalle> createState() => _DetalleState();
}

class _DetalleState extends State<Detalle> {
  final _player = AudioPlayer();
  Duration _posicion = Duration.zero;
  Duration _duracion = Duration.zero;
  bool _sonando = false;
  bool _listo = false;
  int? _abierto;

  @override
  void initState() {
    super.initState();
    _player.positionStream.listen((p) {
      if (mounted) setState(() => _posicion = p);
    });
    _player.playerStateStream.listen((estado) {
      if (estado.processingState == ProcessingState.completed) {
        _player.pause();
        _player.seek(Duration.zero);
      }
      if (mounted) setState(() => _sonando = estado.playing);
    });
    _cargar();
  }

  Future<void> _cargar() async {
    try {
      final d = await _player.setAsset(widget.equipo.audio);
      if (mounted) {
        setState(() {
          _duracion = d ?? Duration.zero;
          _listo = true;
        });
      }
    } catch (_) {
      // Sin archivo: el botón queda desactivado.
    }
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Widget titulo(String t) => Padding(
        padding: const EdgeInsets.only(top: 22, bottom: 8),
        child: Text(t, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
      );

  @override
  Widget build(BuildContext context) {
    final e = widget.equipo;
    final max = _duracion.inMilliseconds.toDouble();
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
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: tarjeta, borderRadius: BorderRadius.circular(16)),
                  child: Row(
                    children: [
                      IconButton(
                        iconSize: 44,
                        color: naranja,
                        icon: Icon(_sonando ? Icons.pause_circle : Icons.play_circle),
                        onPressed: _listo ? () => _sonando ? _player.pause() : _player.play() : null,
                      ),
                      Expanded(
                        child: Slider(
                          activeColor: naranja,
                          max: max,
                          value: _posicion.inMilliseconds.toDouble().clamp(0, max),
                          onChanged: _listo ? (v) => _player.seek(Duration(milliseconds: v.toInt())) : null,
                        ),
                      ),
                    ],
                  ),
                ),
                if (!_listo)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text('Falta el audio ${e.audio}', style: const TextStyle(color: Colors.white54)),
                  ),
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
                titulo('Trofeos (pulsa para ampliar)'),
                for (var i = 0; i < e.trofeos.length; i++)
                  GestureDetector(
                    onTap: () => setState(() => _abierto = _abierto == i ? null : i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: EdgeInsets.all(_abierto == i ? 26 : 14),
                      decoration: BoxDecoration(
                        color: _abierto == i ? Colors.amber.shade800 : tarjeta,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.emoji_events, color: Colors.amber, size: _abierto == i ? 48 : 26),
                          const SizedBox(width: 12),
                          Expanded(child: Text(e.trofeos[i], style: const TextStyle(fontWeight: FontWeight.bold))),
                        ],
                      ),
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
