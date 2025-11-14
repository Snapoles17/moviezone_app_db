import 'package:flutter_test/flutter_test.dart';
import 'package:moviezone_app/main.dart';

void main() {
  testWidgets('App builds without crashing', (tester) async {
    await tester.pumpWidget(const MovieZoneApp());
    expect(find.byType(MovieZoneApp), findsOneWidget);
  });
}