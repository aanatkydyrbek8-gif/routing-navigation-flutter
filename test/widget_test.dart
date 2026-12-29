import 'package:flutter_test/flutter_test.dart';
import 'package:routing_navigation/main.dart';

void main() {
  testWidgets('Navigate to page 2 and back', (tester) async {
    await tester.pumpWidget(const RoutingApp());
    expect(find.text('Routing and Navigation'), findsOneWidget);
    await tester.tap(find.text('Move to Page 2'));
    await tester.pumpAndSettle();
    expect(find.text('Page 2'), findsOneWidget);
    await tester.tap(find.text('Go Back'));
    await tester.pumpAndSettle();
    expect(find.text('Routing and Navigation'), findsOneWidget);
  });
}
