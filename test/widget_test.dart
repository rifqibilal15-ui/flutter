// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:wisatabandung/main.dart';

void main() {
  testWidgets('shows Farm House Lembang details and gallery', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const WisataBandungApp());
    await tester.pumpAndSettle();

    expect(find.text('Farm House Lembang'), findsOneWidget);
    expect(find.text('09.00-18.00 WIB'), findsOneWidget);
    expect(find.text('Rp 35.000'), findsOneWidget);
    expect(find.text('Tentang tempat ini'), findsOneWidget);
    expect(find.text('Galeri wisata Bandung'), findsOneWidget);
  });
}
