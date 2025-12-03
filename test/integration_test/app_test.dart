import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:pet_accessories_shop/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets("Flujo completo de compra", (tester) async {
    app.main();
    await tester.pumpAndSettle();

    // Verificar que estamos en lista de productos
    expect(find.text("Accesorios para Mascotas"), findsOneWidget);

    // Agregar producto
    await tester.tap(find.text("Agregar").first);
    await tester.pumpAndSettle();

    // Abrir carrito
    await tester.tap(find.byIcon(Icons.shopping_cart));
    await tester.pumpAndSettle();

    // Finalizar compra
    await tester.tap(find.byKey(const Key('checkout_button')));
    await tester.pumpAndSettle();

    // Confirmar compra
    await tester.tap(find.text("OK"));
    await tester.pumpAndSettle();

    // Volvió a pantalla principal
    expect(find.text("Accesorios para Mascotas"), findsOneWidget);
  });
}
