import 'package:flutter/material.dart';

import 'models/chat_preview.dart';
import 'pages/cart_page.dart';
import 'pages/detail_chat.dart';
import 'pages/home_page.dart';
import 'pages/list_chat.dart';
import 'pages/login_page.dart';
import 'pages/product_detail_page.dart';
import 'pages/register_page.dart';
import 'theme/app_colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Keranjang Rek',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        scaffoldBackgroundColor: AppColors.background,
        useMaterial3: true,
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        '/home': (context) => const Homepage(),
        '/cart': (context) => const CartPage(),
        '/product-detail': (context) => const ProductDetailPage(),
        '/chat-list': (context) => const ChatListPage(),
        '/chat-detail': (context) {
          final contact =
              ModalRoute.of(context)!.settings.arguments as ChatPreview;
          return ChatScreen(contact: contact);
        },
      },
    );
  }
}
