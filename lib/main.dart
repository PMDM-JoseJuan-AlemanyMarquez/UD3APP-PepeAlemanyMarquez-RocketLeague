import 'package:flutter/material.dart';

void main() => runApp(const RLApp());

class RLApp extends StatelessWidget {
  const RLApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'RL Esports',
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          appBar: AppBar(title: const Text('ROCKET LEAGUE ESPORTS')),
          body: const Center(child: Text('RL Esports')),
        ),
      );
}
