import 'package:flutter/material.dart';
import 'package:food_now/views/screens/favourites_screen.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:device_preview/device_preview.dart'; // ← import
import 'package:food_now/views/screens/splash_screen.dart';
import 'package:food_now/views/screens/home_screen.dart';
import 'package:food_now/views/screens/login_screen.dart';
import 'package:food_now/views/screens/signup_screen.dart';
import 'package:food_now/views/screens/item_detail_screen.dart';
import 'package:food_now/views/screens/combo_detail_screen.dart';
import 'package:food_now/views/screens/payment_screen.dart';
import 'package:food_now/views/screens/confirmation_screen.dart';
import 'package:food_now/views/screens/profile_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://dcmjxpkaemgvgcdrtsdt.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImRjbWp4cGthZW1ndmdjZHJ0c2R0Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODA2MjA2NjMsImV4cCI6MjA5NjE5NjY2M30.VktbvUWR8-lAkskX_UDD83wqhRYa_7eVRzqjuMe-Ik4',
  );

  runApp(
    // ── Wrap with DevicePreview ─────────────────────────
    DevicePreview(
      enabled: true, // ← set false for production build
      builder: (context) => const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,

      // ── Required for DevicePreview ────────────────────
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,

      initialRoute: '/splash',
      getPages: [
        GetPage(name: '/splash', page: () => const SplashScreen()),

        GetPage(
          name: '/login',
          page: () => const LoginScreen(),
          transition: Transition.fadeIn,
        ),

        GetPage(
          name: '/signup',
          page: () => const SignupScreen(),
          transition: Transition.rightToLeft,
        ),

        GetPage(
          name: '/home',
          page: () => const HomeScreen(),
          transition: Transition.fadeIn,
        ),

        GetPage(
          name: '/item-detail',
          page: () => const ItemDetailScreen(),
          transition: Transition.rightToLeft,
        ),

        GetPage(
          name: '/combo-detail',
          page: () => const ComboDetailScreen(),
          transition: Transition.rightToLeft,
        ),

        GetPage(
          name: '/payment',
          page: () => const PaymentScreen(),
          transition: Transition.rightToLeft,
        ),

        GetPage(
          name: '/confirmation',
          page: () => const ConfirmationScreen(),
          transition: Transition.fadeIn,
        ),

        GetPage(
          name: '/profile',
          page: () => const ProfileScreen(),
          transition: Transition.rightToLeft,
        ),

        GetPage(
          name: '/favourites',
          page: () => const FavouritesScreen(),
          transition: Transition.rightToLeft,
        ),
      ],
    );
  }
}
