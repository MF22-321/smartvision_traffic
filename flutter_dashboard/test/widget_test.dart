import 'package:flutter_dashboard/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('SmartVision app opens dashboard page', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: SmartVisionApp()));

    expect(find.text('Dashboard Overview'), findsOneWidget);
    expect(find.text('TOTAL VIOLATION TODAY'), findsOneWidget);
  });
}
