import 'package:flutter_test/flutter_test.dart';
import 'package:musk_app/main.dart';
import 'package:musk_app/injection_container.dart' as di;

void main() {
  testWidgets('App starts', (WidgetTester tester) async {
    await di.init();
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
  });
}
