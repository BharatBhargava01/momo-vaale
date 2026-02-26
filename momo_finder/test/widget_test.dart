import 'package:flutter_test/flutter_test.dart';
import 'package:momo_finder/app.dart';

void main() {
  testWidgets('App launches without errors', (WidgetTester tester) async {
    await tester.pumpWidget(const MomoFinderApp());
    expect(find.text('Momo Finder'), findsOneWidget);
  });
}
