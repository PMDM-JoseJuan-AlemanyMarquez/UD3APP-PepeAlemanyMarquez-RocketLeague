# RL Esports

Aplicación móvil Android desarrollada con Flutter y Dart para aficionados a los deportes electrónicos de Rocket League. Su objetivo es reunir en una misma interfaz resultados de competiciones y fichas de equipos, integrando imágenes, vídeo, sonido y animaciones.

## Descripción

- **Competiciones:** lista de cinco partidos con el nombre de la competición, fecha, equipos y marcador. Al pulsar una tarjeta se abre la pantalla de reproducción de vídeo.
- **Equipos:** cuadrícula con los escudos de Team Falcons, Karmine Corp, Team Vitality y NRG.
- **Detalle de equipo:** región, plantilla de jugadores y trofeos. Incluye reproducción del audio local asociado al equipo, con botones de reproducción/pausa y un deslizador para desplazarse por el audio.
- **Animaciones:** transición del escudo entre la lista y el detalle y ampliación interactiva de los trofeos mediante cambios de color y tamaño.

Los datos son estáticos, incluidos en el código de la aplicación como ejemplo de la temporada 2026; no se consultan servidores ni se actualizan automáticamente.

## Detalles técnicos

- `lib/main.dart`: punto de entrada, `MaterialApp`, tema oscuro y navegación con `BottomNavigationBar`. Un `StatefulWidget` controla la sección seleccionada mediante `setState`.
- `lib/data.dart`: modelos `Equipo` y `Partido`, datos de ejemplo, colores y rutas de los recursos locales.
- `lib/screens/competiciones.dart`: listado de resultados con `ListView.builder` y tarjetas compuestas por `Container`, `Column`, `Row` y `Expanded`.
- `lib/screens/equipos.dart`: cuadrícula de equipos mediante `GridView.count`, imágenes con `Image.asset` y navegación a detalle mediante `Navigator.push` y `MaterialPageRoute`.
- `lib/screens/detalle.dart`: reproducción de audio con `AudioPlayer`, escucha de cambios de estado y posición; `Hero` para la transición de escudos y `AnimatedContainer` de 300 ms para ampliar trofeos.
- `lib/screens/video.dart`: `VideoPlayerController.asset`, inicialización asíncrona con `FutureBuilder`, reproducción/pausa, barra de progreso y reproducción en bucle.

Los controladores multimedia se liberan en `dispose()` para evitar que queden activos al salir de una pantalla. La interfaz se compone de widgets de Flutter, sin paquetes externos de diseño.

## Paquetes y plugins

| Dependencia | Versión declarada | Justificación |
| --- | --- | --- |
| `video_player` | `^2.10.1` | Reproduce los clips MP4 guardados en los assets y ofrece controles de reproducción y progreso. |
| `just_audio` | `^0.10.5` | Reproduce los MP3 locales y permite pausar, avanzar y consultar la posición del audio. |
| `flutter_test` | SDK de Flutter | Dependencia de desarrollo para pruebas de widgets, no para la interfaz. |
| `flutter_lints` | `^5.0.0` | Dependencia de desarrollo para las reglas de análisis estático. |

Las animaciones se implementan con widgets nativos de Flutter (`Hero` y `AnimatedContainer`), sin añadir plugins.

## Recursos multimedia

Los recursos se registran en `pubspec.yaml` y se encuentran en `assets/images/`, `assets/audio/` y `assets/videos/`.

- Se incluyen los cuatro escudos PNG y cuatro pistas MP3.
- Se incluye `mundial_final.mp4`, correspondiente a la final del Mundial. Los otros cuatro clips nombrados en `assets/videos/LEEME.txt` no están en el ZIP: la aplicación muestra un aviso cuando no encuentra el archivo de vídeo.
- Antes de publicar el repositorio, completar la atribución y comprobar los permisos de uso de las imágenes, los audios y el vídeo. El ZIP no especifica sus fuentes.

## Ejecución en Android

Con Flutter, el SDK de Android y un emulador (AVD) o dispositivo Android configurados, ejecutar desde la raíz:

```bash
flutter pub get
flutter run
```

Para las comprobaciones:

```bash
flutter analyze
flutter test
```

Se conserva el `pubspec.lock` original. Si Flutter solicita una versión superior del SDK, usar una versión compatible con las restricciones que indica ese archivo.

## Vídeo explicativo (máximo 4 minutos)

Pendiente: añadir el enlace de YouTube del vídeo oculto (no listado), con demostración en AVD o móvil, explicación del funcionamiento y del código relevante, y una muestra del audio y el vídeo.

## Historial del repositorio

El proyecto existente se recibió como un ZIP sin historial Git. Los commits organizan retrospectivamente su contenido por etapas funcionales; las fechas Git corresponden a la creación de esta reconstrucción, no a las fechas de desarrollo originales.
