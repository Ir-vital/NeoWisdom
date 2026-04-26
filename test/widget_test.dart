import 'package:flutter_test/flutter_test.dart';

import 'package:neowisdom/main.dart';

void main() {
  testWidgets('NeoWisdom home renders', (WidgetTester tester) async {
    await tester.pumpWidget(const NeoWisdomApp());
    await tester.pumpAndSettle();

    expect(find.text('NeoWisdom'), findsWidgets);
    expect(find.text('Motivation'), findsOneWidget);
  });
}
