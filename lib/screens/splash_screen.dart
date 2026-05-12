import 'package:flutter/material.dart';
import '../core/colors.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // الانتقال للشاشة التالية بعد 3 ثوانٍ
    Future.delayed(const Duration(seconds: 3), () {
      if (context.mounted) Navigator.pushReplacementNamed(context, '/onboarding');
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // استخدام صورتك dec.png كخلفية (Pattern)
          Opacity(
            opacity: 0.15,
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/Illustration.png'),
                  repeat: ImageRepeat.repeat,
                  scale: 2.0,
                ),
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // صورة سكوتر التوصيل (رابط خارجي لضمان المطابقة التامة للتصميم)
                Image.network(
                  'https://ouch-cdn2.icons8.com/Vp9r9-rR3XGqX2YvV_o-r1_u2v0e-P5f-X8f7p9Q0Y0/rs:fit:368:368/czM6Ly9pY29uczgu/b3VjaC1wcm9kLmFz/c2V0cy9zdmcvNzI2/LzQ1MDRlMGY3LWZi/OTctNDkzNS1iOGU1/LWI5ZjY4M2I0ZGIz/NC5zdmc.png',
                  width: 280,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.delivery_dining, size: 150, color: AppColors.primary),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Food Couriers',
                  style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
