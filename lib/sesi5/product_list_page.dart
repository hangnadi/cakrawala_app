import 'package:flutter/material.dart';

// Model Product didefinisikan di sini agar bisa diimport oleh halaman lain
class Product {
  final String name;
  final String description;
  final double price;
  final String imageUrl;

  Product({
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
  });
}

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {

  final List<Product> products = [
    Product(
      name: 'Wireless Headphones',
      description: 'High-quality noise-canceling headphones.',
      price: 199.99,
      imageUrl: 'https://picsum.photos/200/300?random=1',
    ),
    Product(
      name: 'Smartphone',
      description: 'Latest model with a stunning display.',
      price: 799.00,
      imageUrl: 'https://picsum.photos/200/300?random=2',
    ),
    Product(
      name: 'Laptop Pro',
      description: 'Powerful laptop for professionals.',
      price: 1299.50,
      imageUrl: 'https://picsum.photos/200/300?random=3',
    ),
    Product(
      name: 'Smart Watch',
      description: 'Track your fitness and notifications.',
      price: 149.99,
      imageUrl: 'https://picsum.photos/200/300?random=4',
    ),
    Product(
      name: 'Gaming Mouse',
      description: 'Ergonomic mouse with RGB lighting.',
      price: 59.90,
      imageUrl: 'https://picsum.photos/200/300?random=5',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product List'),
        backgroundColor: Colors.blueAccent,
      ),
      body: GridView.builder(
        itemCount: products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.7,
        ),
        itemBuilder: (context, index) {
          final product = products[index];
          return GestureDetector(
            onTap: () async {
              final result = await Navigator.pushNamed(
                context,
                "/product-detail",
                arguments: product,
              );
              if (result == true) {
                setState(() {
                  products.removeAt(index);
                });
              }
            },
            child: Card(
              elevation: 4,
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.network(
                    product.imageUrl,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.name,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(product.description),
                        Text(
                          '\$${product.price}',
                          style: const TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
