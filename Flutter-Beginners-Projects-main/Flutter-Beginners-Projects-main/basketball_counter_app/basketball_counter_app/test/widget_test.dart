// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility that Flutter provides. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:basketball_counter_app/main.dart';

void main() {
  testWidgets('Basketball counter app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(PointsCounter());

    // Verify that our app builds successfully.
    expect(find.text('Points Counter'), findsOneWidget);
    expect(find.text('Team E'), findsOneWidget);
    expect(find.text('Team B'), findsOneWidget);

    // Verify that both teams start at 0.
    expect(find.text('0'), findsNWidgets(2));
  });
}
