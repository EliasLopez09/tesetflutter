import 'package:flutter_test/flutter_test.dart';
import 'package:pet_accessories_shop/services/cart_service.dart';
import 'package:pet_accessories_shop/models/product.dart';

void main() {
  group("CartService Tests", () {
    late CartService cart;
    late Product product;

    setUp(() {
      cart = CartService();
      product = Product(
        id: '1',
        name: 'Collar',
        price: 10.0,
        category: 'Accesorios',
        stock: 5,
      );
    });

    test("Agregar un producto al carrito", () {
      cart.addItem(product);
      expect(cart.items.length, 1);
      expect(cart.items['1']!.quantity, 1);
    });

    test("Incrementar cantidad de un mismo producto", () {
      cart.addItem(product);
      cart.addItem(product);
      expect(cart.items['1']!.quantity, 2);
    });

    test("Actualizar cantidad del producto", () {
      cart.addItem(product);
      cart.updateQuantity('1', 5);
      expect(cart.items['1']!.quantity, 5);
    });

    test("Eliminar producto", () {
      cart.addItem(product);
      cart.removeItem('1');
      expect(cart.items.length, 0);
    });

    test("Total calculado correctamente", () {
      cart.addItem(product);
      cart.addItem(product); // 2 x 10 = 20
      expect(cart.total, 20.0);
    });

    test("Vaciar carrito", () {
      cart.addItem(product);
      cart.addItem(product);
      cart.clear();
      expect(cart.items.length, 0);
    });
  });
}
