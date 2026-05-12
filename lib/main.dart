import 'package:flutter/material.dart';
import 'core/colors.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/auth_screen.dart';
import 'screens/home_screen.dart'; // هذا الملف يحتوي الآن على MainScreen
import 'screens/detail_menu_screen.dart';
import 'screens/order_details_screen.dart';
import 'screens/finish_order_screen.dart';
import 'screens/meal_menu_screen.dart';
void main() {
  runApp(const FoodDeliveryApp());
}
class FoodDeliveryApp extends StatelessWidget {
  const FoodDeliveryApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Food Delivery App',
      theme: ThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
        ),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/auth': (context) => const AuthScreen(),
        '/home': (context) => const MainScreen(), // التعديل هنا لاستخدام MainScreen
        '/detail': (context) => const DetailMenuScreen(),
        '/order_details': (context) => const OrderDetailsScreen(),
        '/finish_order': (context) => const FinishOrderScreen(),
        '/meal_menu': (context) => const MealMenuScreen(),
      },
    );
  }
}
