import 'package:flutter/material.dart';
import 'package:my_grocery_app/profile.dart';
import 'package:my_grocery_app/cart.dart';
import 'package:my_grocery_app/shop.dart';
import 'package:my_grocery_app/newsstand.dart';
import 'package:my_grocery_app/info.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFFF4F4F4),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 40),
            color: Colors.transparent,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                CircleAvatar(
                  radius: 45,
                  backgroundColor: Colors.black12,
                  child: Icon(Icons.person, size: 55, color: Color(0xfffefefe)),
                ),
                SizedBox(height: 12),
                Text(
                  "Chan Lou",
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "chan@gmail.com",
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
              ],
            ),
          ),
          const Divider(thickness: 1, color: Colors.grey),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildMenuItem(
                  context,
                  icon: Icons.shop_outlined,
                  title: "Shop",
                  page: const Shop(),
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.article_outlined,
                  title: "Newsstand",
                  page: const Newsstand(),
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.info_outline,
                  title: "Who We Are",
                  page: const Info(),
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.person_outline,
                  title: "My Profile",
                  page: const Profile(),
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.shopping_basket_outlined,
                  title: "Basket",
                  page: const Cart(),
                ),
              ],
            ),
          ),
          const Divider(thickness: 1, color: Colors.grey),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: ListTile(
              leading: const Icon(Icons.logout, color: Colors.redAccent),
              title: const Text(
                "Logout",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.redAccent,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Logged out successfully!"),
                    duration: Duration(seconds: 1),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context,
      {required IconData icon, required String title, required Widget page}) {
    return ListTile(
      leading: Icon(icon, color: Colors.grey[800]),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          color: Colors.black87,
          fontWeight: FontWeight.w500,
        ),
      ),
      hoverColor: Colors.grey.shade300,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => page),
        );
      },
    );
  }
}
