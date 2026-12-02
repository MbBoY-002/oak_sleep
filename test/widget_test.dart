
import 'package:flutter_test/flutter_test.dart';
import 'package:oak_sleep/main.dart';

void main() {
  testWidgets('Oak Sleep launches successfully',
      (WidgetTester tester) async {

    await tester.pumpWidget(const OakSleepApp());

    expect(find.text('Oak Sleep'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
  });
}
