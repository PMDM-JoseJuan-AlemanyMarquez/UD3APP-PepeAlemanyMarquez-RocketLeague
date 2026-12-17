import 'package:flutter/material.dart';

// Datos fijos de la temporada 2026 (las plantillas pueden haber cambiado después).
class Equipo {
  final String id, nombre, region;
  final Color color;
  final List<String> plantilla, trofeos;
  const Equipo(this.id, this.nombre, this.region, this.color, this.plantilla, this.trofeos);
  String get escudo => 'assets/images/$id.png';
  String get audio => 'assets/audio/$id.mp3';
}

class Partido {
  final String id, competicion, fecha, local, marcador, visitante;
  const Partido(this.id, this.competicion, this.fecha, this.local, this.marcador, this.visitante);
  String get video => 'assets/videos/$id.mp4';
}

const fondo = Color(0xFF0B1020);
const tarjeta = Color(0xFF151B30);
const azul = Color(0xFF1E88FF);
const naranja = Color(0xFFFF7A1A);

const equipos = [
  Equipo('falcons', 'Team Falcons', 'Oriente Medio y Norte de África', Color(0xFF1B9E5A),
      ['Rw9', 'Kiileerrz', 'dralii', 'id7oom'], ['Campeonato del Mundo 2026']),
  Equipo('karmine', 'Karmine Corp', 'Europa', Color(0xFF1E5BFF),
      ['Vatira', 'Atow', 'juicy', 'Entrenador: Extra'], ['Major de París 2026', 'Major de Birmingham 2025']),
  Equipo('vitality', 'Team Vitality', 'Europa', Color(0xFFE6B800),
      ['zen', 'ExoTiiK', 'stizzy', 'Entrenador: Eversax'], ['Campeonato del Mundo 2022-23']),
  Equipo('nrg', 'NRG', 'Norteamérica', Color(0xFFD7263D),
      ['Atomic', 'BeastMode', 'Daniel', 'Entrenador: Satthew'], ['Campeonato del Mundo 2025']),
];

const partidos = [
  Partido('mundial_final', 'Mundial 2026, final', '20/09/2026', 'Team Falcons', '4 - 0', 'Spacestation'),
  Partido('mundial_semi', 'Mundial 2026, semifinal', '20/09/2026', 'Team Falcons', '4 - 2', 'Karmine Corp'),
  Partido('paris_final', 'Major de París, final', '24/05/2026', 'Karmine Corp', '4 - 1', 'Twisted Minds'),
  Partido('paris_semi', 'Major de París, semifinal', '24/05/2026', 'Karmine Corp', '4 - 3', 'Team Vitality'),
  Partido('boston_final', 'Major de Boston, final', '22/02/2026', 'Gentle Mates', '4 - 2', 'Team Vitality'),
];
