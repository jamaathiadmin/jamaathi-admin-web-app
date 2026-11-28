import 'package:flutter_test/flutter_test.dart';
import 'package:jamaathi_web/app/app.dart';

void main() {
  testWidgets('JamaathApp renders login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const JamaathApp());
    expect(find.text('Sign In to your Account'), findsOneWidget);
  });
}
