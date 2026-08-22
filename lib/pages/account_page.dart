import 'package:flutter/material.dart';

/// File tambahan di luar STRUKTUR FILE yang diminta — dibutuhkan supaya
/// Homepage.PageView (Home/Cart/Account) bisa kompil. Belum ada spec visual
/// untuk tab ini; diisi Fase berikutnya.
class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Account Placeholder')),
    );
  }
}
