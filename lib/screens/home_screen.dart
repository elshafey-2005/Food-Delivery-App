import 'package:flutter/material.dart';
import '../core/colors.dart';
import '../models/cart_item.dart';
import 'order_details_screen.dart';
import 'meal_menu_screen.dart';
import 'profile_screen.dart';
import 'chat_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomeScreenContent(),
    const ProfileScreen(),
    const OrderDetailsScreen(),
    const ChatScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        height: 80,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildNavItem(0, Icons.home, 'Home'),
            _buildNavItem(1, Icons.person_outline, 'Profile'),
            _buildNavItem(2, Icons.shopping_cart_outlined, 'Cart'),
            _buildNavItem(3, Icons.chat_bubble_outline, 'Chat'),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    bool isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.lightPink : Colors.transparent,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.primary : Colors.grey,
            ),
            if (isSelected) ...[
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}

class HomeScreenContent extends StatelessWidget {
  const HomeScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(Icons.menu, size: 28),
                  const Column(
                    children: [
                      Text('Freedom way, Lekki phase', style: TextStyle(color: Colors.grey, fontSize: 12)),
                      Text('Lagos, Nigeria', style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const CircleAvatar(
                    radius: 20,
                    backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=12'),
                  ),
                ],
              ),
            ),
            // Search
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(15)),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: 'Search',
                    icon: Icon(Icons.search, color: Colors.grey),
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Banner
            _buildBanner(),
            const SizedBox(height: 20),
            // Categories
            _buildCategories(),
            const SizedBox(height: 20),
            // Food Items
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(child: _buildFoodCard(context, 'h1', 'Chicken burger', 'Burger Factory', '20.00', '3.0', 'https://pngimg.com/uploads/burger_sandwich/burger_sandwich_PNG4135.png')),
                  const SizedBox(width: 15),
                  Expanded(child: _buildFoodCard(context, 'h2', 'Cheese burger', 'Burger King', '15.00', '4.0', 'https://pngimg.com/uploads/burger_sandwich/burger_sandwich_PNG4133.png')),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _buildPopularHeader(context),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        height: 160,
        decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(20)),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Special Offer\nfor March', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: AppColors.primary),
                    child: const Text('Buy Now'),
                  ),
                ],
              ),
            ),
            Positioned(right: 0, bottom: 0, child: Image.network('https://pngimg.com/uploads/burger_sandwich/burger_sandwich_PNG4135.png', height: 140)),
          ],
        ),
      ),
    );
  }

  Widget _buildCategories() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.only(left: 20),
      child: Row(
        children: [
          _categoryChip('Burger', Icons.fastfood, true),
          _categoryChip('Pizza', Icons.local_pizza, false),
          _categoryChip('Sandwich', Icons.lunch_dining, false),
        ],
      ),
    );
  }

  Widget _categoryChip(String label, IconData icon, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 15),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Icon(icon, color: isSelected ? Colors.white : AppColors.primary, size: 20),
          const SizedBox(width: 8),
          Text(label, style: TextStyle(color: isSelected ? Colors.white : Colors.black, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildFoodCard(BuildContext context, String id, String title, String restaurant, String price, String rating, String img) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/detail'),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))]),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [const Icon(Icons.star, color: Colors.amber, size: 14), Text(' $rating', style: const TextStyle(fontWeight: FontWeight.bold))]),
            Center(child: Image.network(img, height: 80, errorBuilder: (c, e, s) => const Icon(Icons.fastfood, size: 50))),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('\$$price', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                GestureDetector(
                  onTap: () {
                    cartProvider.addItem(CartItem(
                      id: id,
                      title: title,
                      restaurant: restaurant,
                      price: double.parse(price),
                      img: img,
                    ));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('$title added!'), duration: const Duration(seconds: 1), behavior: SnackBarBehavior.floating),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(4), 
                    decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(8)), 
                    child: const Icon(Icons.add, color: Colors.white, size: 16)
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPopularHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text('Popular Meal Menu', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          TextButton(onPressed: () => Navigator.pushNamed(context, '/meal_menu'), child: const Text('See All >', style: TextStyle(color: AppColors.primary))),
        ],
      ),
    );
  }
}
