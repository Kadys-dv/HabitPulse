import 'package:flutter_test/flutter_test.dart';

import 'package:app/main.dart';

void main() {
  testWidgets('RitmoraX abre a tela inicial', (WidgetTester tester) async {
    await tester.pumpWidget(const RitmoraXApp());

    expect(find.text('RitmoraX'), findsWidgets);
    expect(find.text('Hábitos, rotina e consistência'), findsOneWidget);
  });
}
