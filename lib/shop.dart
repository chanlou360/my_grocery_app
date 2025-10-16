import 'package:flutter/material.dart';
import 'package:my_grocery_app/app_drawer.dart';
import 'cart_data.dart'; // global cart list

class Shop extends StatefulWidget {
  const Shop({super.key});

  @override
  State<Shop> createState() => _ShopState();
}

class _ShopState extends State<Shop> {
  final Set<int> favoriteItems = {};
  late List<Map<String, String>> products;
  bool isSearching = false;
  String searchQuery = '';

  final List<Map<String, String>> originalProducts = [
    {
      'name': 'iPhone 14 Pro',
      'price': '₱70,000.00',
      'image': 'https://m.media-amazon.com/images/I/61bK6PMOC3L._AC_SL1500_.jpg'
    },
    {
      'name': 'Sony WH-1000XM5 Headphones',
      'price': '₱19,500.00',
      'image': 'https://m.media-amazon.com/images/I/61+btxzpfDL._AC_SL1500_.jpg'
    },
    {
      'name': 'Apple Watch Ultra',
      'price': '₱45,000.00',
      'image': 'https://m.media-amazon.com/images/I/91z5KuonXrL._AC_SL1500_.jpg'
    },
    {
      'name': 'Nintendo Switch OLED',
      'price': '₱21,000.00',
      'image': 'https://m.media-amazon.com/images/I/61-PblYntsL._AC_SL1500_.jpg'
    },
    {
      'name': 'iPad Pro 12.9"',
      'price': '₱60,000.00',
      'image': 'https://m.media-amazon.com/images/I/61NGnpjoRDL._AC_SL1500_.jpg'
    },
    {
      'name': 'Logitech MX Master 3S Mouse',
      'price': '₱6,500.00',
      'image': 'https://m.media-amazon.com/images/I/61ni3t1ryQL._AC_SL1500_.jpg'
    },
  ];

  @override
  void initState() {
    super.initState();
    products = List.from(originalProducts);
  }

  void sortAZ() {
    setState(() {
      products.sort((a, b) => a['name']!.compareTo(b['name']!));
    });
  }

  void resetDefault() {
    setState(() {
      products = List.from(originalProducts);
    });
  }

  List<Map<String, String>> get filteredProducts {
    if (searchQuery.isEmpty) return products;
    return products
        .where(
            (p) => p['name']!.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: isSearching
              ? TextField(
                  autofocus: true,
                  decoration: const InputDecoration(
                    hintText: 'Search products...',
                    border: InputBorder.none,
                  ),
                  onChanged: (value) {
                    setState(() {
                      searchQuery = value;
                    });
                  },
                )
              : const Text('Shop'),
          actions: [
            // Toggle search icon
            IconButton(
              icon: Icon(isSearching ? Icons.close : Icons.search),
              onPressed: () {
                setState(() {
                  isSearching = !isSearching;
                  searchQuery = '';
                });
              },
            ),
            // Cart icon
            IconButton(
              icon: const Icon(Icons.shopping_cart_outlined),
              onPressed: () {
                Navigator.of(context).pushNamed('/cart');
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Opening your cart...'),
                    duration: Duration(seconds: 1),
                  ),
                );
              },
            ),
          ],
        ),
        drawer: const AppDrawer(),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                'Chan Gadgets 💻📱 ',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              // 🟣 Sort buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: resetDefault,
                    child: const Text('Default'),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: sortAZ,
                    child: const Text('A - Z'),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  itemCount: filteredProducts.length,
                  itemBuilder: (context, index) {
                    final product = filteredProducts[index];
                    final isFavorite = favoriteItems.contains(index);

                    return Container(
                      margin: const EdgeInsets.symmetric(
                          vertical: 6, horizontal: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            product['image']!,
                            height: 60,
                            width: 60,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                const Icon(Icons.broken_image,
                                    color: Colors.grey),
                          ),
                        ),
                        title: Text(product['name']!),
                        subtitle: Text(product['price']!),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: Icon(
                                isFavorite
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: isFavorite ? Colors.red : Colors.grey,
                              ),
                              onPressed: () {
                                setState(() {
                                  isFavorite
                                      ? favoriteItems.remove(index)
                                      : favoriteItems.add(index);
                                });
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.add_shopping_cart),
                              onPressed: () {
                                cartItems.add(product);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                        '${product['name']} added to cart!'),
                                    duration: const Duration(seconds: 1),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
