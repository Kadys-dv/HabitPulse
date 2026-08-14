import 'package:flutter_test/flutter_test.dart';

import 'package:app/main.dart';

void main() {
  testWidgets('HabitPulse abre a tela inicial', (WidgetTester tester) async {
    await tester.pumpWidget(const HabitPulseApp());

    expect(find.text('HabitPulse'), findsWidgets);
    expect(find.text('Hábitos, rotina e consistência'), findsOneWidget);
  });
}
