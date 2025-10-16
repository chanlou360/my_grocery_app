import 'package:flutter/material.dart';
import 'package:my_grocery_app/app_drawer.dart';
import 'cart_data.dart'; // global cart list

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  final Map<int, int> quantities = {};

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < cartItems.length; i++) {
      quantities[i] = 1;
    }
  }

  double get subtotal {
    double sum = 0;
    for (int i = 0; i < cartItems.length; i++) {
      final item = cartItems[i];
      final price = double.tryParse(
              item['price']!.replaceAll('₱', '').replaceAll(',', '')) ??
          0;
      sum += price * (quantities[i] ?? 1);
    }
    return sum;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'My Basket',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      drawer: const AppDrawer(),
      body: cartItems.isEmpty
          ? const Center(child: Text('Your basket is empty!'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final item = cartItems[index];
                      final quantity = quantities[index] ?? 1;
                      final price = double.tryParse(item['price']!
                              .replaceAll('₱', '')
                              .replaceAll(',', '')) ??
                          0;
                      final totalPrice = price * quantity;

                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 15),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // 🖼 Product Image
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                item['image']!,
                                height: 60,
                                width: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    const Icon(Icons.image_not_supported,
                                        color: Colors.grey),
                              ),
                            ),
                            const SizedBox(width: 15),

                            // 🛒 Product Info
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item['name']!,
                                    style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '₱${price.toStringAsFixed(2)} each',
                                    style: const TextStyle(
                                        color: Colors.green,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  const SizedBox(height: 4),
                                  // Quantity dropdown
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(color: Colors.grey),
                                    ),
                                    child: DropdownButton<int>(
                                      value: quantity,
                                      underline: const SizedBox(),
                                      isDense: true,
                                      items: List.generate(
                                        10,
                                        (i) => DropdownMenuItem(
                                          value: i + 1,
                                          child: Text('${i + 1}'),
                                        ),
                                      ),
                                      onChanged: (val) {
                                        setState(() {
                                          quantities[index] = val ?? 1;
                                        });
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Text(
                              '₱${totalPrice.toStringAsFixed(2)}',
                              style: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    border: const Border(
                        top: BorderSide(color: Colors.grey, width: 0.5)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Subtotal: ₱${subtotal.toStringAsFixed(2)}',
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => const CheckoutPage()));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green[700],
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text('Proceed to Checkout'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: const [
            Text(
              'Shipping',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text('The address your order will ship to:'),
            SizedBox(height: 10),
            _CheckoutTextField(label: 'Full name'),
            SizedBox(height: 10),
            _CheckoutTextField(label: 'Address'),
            SizedBox(height: 10),
            _CheckoutTextField(label: 'City'),
            SizedBox(height: 10),
            _CheckoutTextField(label: 'Country'),
            SizedBox(height: 10),
            _CheckoutTextField(label: 'State'),
            SizedBox(height: 10),
            _CheckoutTextField(label: 'Zip Code'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: null,
              child: Text('Proceed to Payment'),
            ),
          ],
        ),
      ),
    );
  }
}

class _CheckoutTextField extends StatelessWidget {
  final String label;
  const _CheckoutTextField({required this.label});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration:
          InputDecoration(labelText: label, border: OutlineInputBorder()),
    );
  }
}
