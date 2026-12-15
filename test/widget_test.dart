
import 'package:flutter_test/flutter_test.dart';
import 'package:campus_app/main.dart';

void main() {
  testWidgets('Campus App opens successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const CampusApp());
    await tester.pumpAndSettle();

    expect(find.text('Create Account'), findsOneWidget);
  });
}
