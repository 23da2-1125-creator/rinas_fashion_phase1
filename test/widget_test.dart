import 'package:flutter_test/flutter_test.dart';

import 'package:rinas_fashion_phase1/main.dart';

void main() {
  testWidgets('Rinas Fashion app launches', (WidgetTester tester) async {
    await tester.pumpWidget(const RinasFashionApp());
    expect(find.byType(RinasFashionApp), findsOneWidget);
  });
}
