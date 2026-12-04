import 'package:blinkitclone/domain/cart/cart.dart';
import 'package:blinkitclone/repository/screens/cart/cartscreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(cart.clear);

  test('the cart counts quantities and totals', () {
    final milk = bestsellers.first;
    cart.add(milk);
    cart.add(milk);
    expect(cart.quantityOf(milk), 2);
    expect(cart.total, milk.price * 2);
    cart.remove(milk);
    cart.remove(milk);
    cart.remove(milk);
    expect(cart.isEmpty, isTrue);
  });

  testWidgets('adding a bestseller fills the cart, and ordering empties it', (tester) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(MaterialApp(home: CartScreen()));
    expect(find.text('Reordering will be easy'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('add-milk')));
    await tester.pump();
    expect(find.text('Total: ₹33'), findsOneWidget);

    await tester.tap(find.text('Place order (demo)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();
    expect(find.text('Reordering will be easy'), findsOneWidget);
  });
}
