import 'package:flutter_test/flutter_test.dart';
import 'package:pet_accessories_shop/models/product.dart';

void main() {
  group("Product Model Tests", () {
    test("Crea un producto correctamente", () {
      final product = Product(
        id: '1',
        name: 'Collar',
        price: 10.5,
        category: 'Accesorios',
        stock: 5,
      );

      expect(product.id, '1');
      expect(product.name, 'Collar');
      expect(product.price, 10.5);
      expect(product.category, 'Accesorios');
      expect(product.stock, 5);
    });

    test("copyWith funciona correctamente", () {
      final product = Product(
        id: '1',
        name: 'Collar',
        price: 10.5,
        category: 'Accesorios',
        stock: 5,
      );

      final updated = product.copyWith(price: 15.0, stock: 8);

      expect(updated.price, 15.0);
      expect(updated.stock, 8);
      expect(updated.name, 'Collar'); // unchanged
    });

    test("toJson y fromJson funcionan correctamente", () {
      final original = Product(
        id: '1',
        name: 'Juguete',
        price: 20.0,
        category: 'Juguetes',
        stock: 3,
      );

      final json = original.toJson();
      final newProduct = Product.fromJson(json);

      expect(newProduct.id, original.id);
      expect(newProduct.name, original.name);
      expect(newProduct.price, original.price);
      expect(newProduct.category, original.category);
      expect(newProduct.stock, original.stock);
    });
  });
}
