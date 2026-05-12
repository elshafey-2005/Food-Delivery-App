import 'package:flutter/material.dart';
import '../core/colors.dart';
import '../models/cart_item.dart';

class MealMenuScreen extends StatelessWidget {
  const MealMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: AppColors.lightPink,
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.primary, size: 18),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: CircleAvatar(
              backgroundColor: AppColors.lightPink,
              child: IconButton(
                icon: const Icon(Icons.shopping_cart_outlined, color: AppColors.primary),
                onPressed: () => Navigator.pushNamed(context, '/order_details'),
              ),
            ),
          )
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
            child: Text(
              'Meal Menu',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(15),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Search',
                  icon: Icon(Icons.search, color: Colors.grey),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _buildMenuItem(context, 'm1', 'Chicken Spaghetti', '1 Big Pack', '7', 'https://pngimg.com/uploads/spaghetti/spaghetti_PNG100.png'),
                _buildMenuItem(context, 'm2', 'Jollof Rice', '1 Combo pack', '10', 'https://pngimg.com/uploads/rice/rice_PNG14.png'),
                _buildMenuItem(context, 'm3', 'Fruity Pancakes', 'Noodle Home', '12', 'https://pngimg.com/uploads/pancake/pancake_PNG98.png'),
                _buildMenuItem(context, 'm4', 'Pepper Pizza', '1kg box of Pizza', '15', 'https://pngimg.com/uploads/pizza/pizza_PNG44090.png'),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, String id, String title, String desc, String price, String img) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5)),
        ],
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pushNamed(context, '/detail'),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(img, width: 60, height: 60, fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.fastfood, size: 40, color: Colors.grey),
              ),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/detail'),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text(desc, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                  const SizedBox(height: 5),
                  Text('\$$price', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 18)),
                ],
              ),
            ),
          ),
          IconButton(
            onPressed: () {
              cartProvider.addItem(CartItem(
                id: id,
                title: title,
                restaurant: desc,
                price: double.parse(price),
                img: img,
              ));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('$title added to cart'),
                  duration: const Duration(seconds: 1),
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: AppColors.primary,
                ),
              );
            },
            icon: const CircleAvatar(
              backgroundColor: AppColors.primary,
              child: Icon(Icons.add, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }
}
