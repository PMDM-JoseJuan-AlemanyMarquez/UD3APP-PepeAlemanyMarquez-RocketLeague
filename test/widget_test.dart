import 'package:flutter_test/flutter_test.dart';
import 'package:rl_esports/main.dart';

void main() {
  testWidgets('Arranca en competiciones', (tester) async {
    await tester.pumpWidget(const RLApp());
    expect(find.text('ROCKET LEAGUE ESPORTS'), findsOneWidget);
    expect(find.text('Competiciones'), findsOneWidget);
    expect(find.text('Mundial 2026, final'), findsOneWidget);
  });

  testWidgets('Permite acceder a la sección de equipos', (tester) async {
    await tester.pumpWidget(const RLApp());
    await tester.tap(find.text('Equipos'));
    await tester.pumpAndSettle();
    expect(find.text('Team Falcons'), findsOneWidget);
    expect(find.text('Karmine Corp'), findsOneWidget);
  });
}
