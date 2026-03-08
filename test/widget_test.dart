import 'package:flutter_test/flutter_test.dart';
import 'package:insightly/main.dart';

void main() {
  testWidgets('Insightly smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const InsightlyApp());
    expect(find.byType(InsightlyApp), findsOneWidget);
  });
}
