import 'package:blinkitclone/repository/screens/search/searchscreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('search ignores case and line breaks in names', () {
    expect(searchProducts('GULAB').single.id, 'gulab-jamun');
    expect(searchProducts('jamun by bikano').single.id, 'gulab-jamun');
    expect(searchProducts('zzz'), isEmpty);
  });

  testWidgets('shows an empty state with a way back', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SearchScreen(initialQuery: 'zzz')));
    expect(find.text('Nothing matches "zzz"'), findsOneWidget);
    await tester.tap(find.text('Show all products'));
    await tester.pump();
    expect(find.text('Milk'), findsOneWidget);
  });
}
