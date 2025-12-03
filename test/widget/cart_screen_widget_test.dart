import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:pet_accessories_shop/screens/cart_screen.dart';
import 'package:pet_accessories_shop/services/cart_service.dart';
import 'package:pet_accessories_shop/models/product.dart';

Widget createTestWidget() {
  return ChangeNotifierProvider(
    create: (_) => CartService()
      ..addItem(Product(
        id: '1',
        name: 'Collar',
        price: 10.0,
        category: 'Accesorios',
        stock: 5,
      )),
    child: const MaterialApp(
      home: CartScreen(),
    ),
  );
}

void main() {
  testWidgets("Incrementar y disminuir cantidad", (tester) async {
    await tester.pumpWidget(createTestWidget());

    expect(find.text('1'), findsOneWidget); // initial quantity

    await tester.tap(find.byKey(const Key('increase_1')));
    await tester.pump();
    expect(find.text('2'), findsOneWidget);

    await tester.tap(find.byKey(const Key('decrease_1')));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets("Eliminar producto del carrito", (tester) async {
    await tester.pumpWidget(createTestWidget());

    await tester.tap(find.byKey(const Key('remove_1')));
    await tester.pump();

    expect(find.byKey(const Key('empty_cart_message')), findsOneWidget);
  });
}
