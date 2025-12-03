import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/product.dart';
import 'services/cart_service.dart';
import 'screens/cart_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartService()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pet Accessories Shop',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ProductListScreen(),
    );
  }
}

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartService = Provider.of<CartService>(context);

    final products = [
      Product(
        id: '1',
        name: 'Collar para Perro',
        price: 25.0,
        category: 'Collares',
        stock: 10,
      ),
      Product(
        id: '2',
        name: 'Juguete para Gato',
        price: 15.0,
        category: 'Juguetes',
        stock: 20,
      ),
      Product(
        id: '3',
        name: 'Cama para Mascotas',
        price: 45.0,
        category: 'Camas',
        stock: 5,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Accesorios para Mascotas'),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartScreen()),
                  );
                },
              ),
              Positioned(
                right: 6,
                top: 6,
                child: CircleAvatar(
                  radius: 10,
                  backgroundColor: Colors.red,
                  child: Text(
                    cartService.items.length.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ),
              )
            ],
          )
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (_, index) {
          final product = products[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text(product.name),
              subtitle: Text(
                '\$${product.price.toStringAsFixed(2)} - Stock: ${product.stock}',
              ),
              trailing: ElevatedButton(
                onPressed: () => cartService.addItem(product),
                child: const Text("Agregar"),
              ),
            ),
          );
        },
      ),
    );
  }
}
