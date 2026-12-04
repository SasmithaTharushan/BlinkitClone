import 'package:blinkitclone/domain/address/address_book.dart';
import 'package:blinkitclone/repository/widgets/addresswidgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(addressBook.clear);

  test('keeps addresses once and picks another when the chosen one is removed', () {
    addressBook.add('12 Lake Road');
    addressBook.add('  ');
    addressBook.add('7 Hill Street');
    addressBook.add('12 Lake Road');
    expect(addressBook.all, ['12 Lake Road', '7 Hill Street']);
    addressBook.remove('12 Lake Road');
    expect(addressBook.selected, '7 Hill Street');
  });

  testWidgets('an address can be added from the header', (tester) async {
    await tester.pumpWidget(const MaterialApp(
        home: Scaffold(body: AddressLine(color: Colors.black))));
    await tester.tap(find.text('HOME - Add your address'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '12 Lake Road');
    await tester.tap(find.text('Save address'));
    await tester.pump();
    expect(find.text('HOME - 12 Lake Road'), findsOneWidget);
  });
}
