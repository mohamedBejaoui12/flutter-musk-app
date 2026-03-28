import 'package:flutter_test/flutter_test.dart';
import 'package:musk_app/injection_container.dart' as di;

import 'package:musk_app/main.dart';

void main() {
  testWidgets('App shell renders', (WidgetTester tester) async {
    await di.init();
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('MUSK LUXE'), findsOneWidget);
  });
}
