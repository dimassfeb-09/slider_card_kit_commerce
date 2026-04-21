import 'package:flutter_test/flutter_test.dart';
import 'package:example/main.dart';

void main() {
  testWidgets('verify example app loads', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CommerceExampleApp());

    // Verify that the home page loads with the title.
    expect(find.text('Commerce Component Kit'), findsOneWidget);
  });
}
