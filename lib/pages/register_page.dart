import 'package:flutter/material.dart';

import '../utils/validators.dart';
import '../widgets/auth_button.dart';
import '../widgets/auth_header.dart';
import '../widgets/auth_text_field.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  /// Key khusus field Confirm Password supaya bisa divalidasi ulang sendiri
  /// tiap Password berubah, tanpa memaksa seluruh form menampilkan error.
  final _confirmFieldKey = GlobalKey<FormFieldState<String>>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Re-validasi Confirm tiap kali Password ATAU Confirm berubah — bukan
    // cuma saat Password berubah, supaya urutan isi field apa pun (Password
    // dulu baru Confirm, atau sebaliknya) tetap terdeteksi.
    _passwordController.addListener(_revalidateConfirm);
    _confirmController.addListener(_revalidateConfirm);
  }

  @override
  void dispose() {
    _passwordController.removeListener(_revalidateConfirm);
    _confirmController.removeListener(_revalidateConfirm);
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _revalidateConfirm() {
    // Diam sampai user mulai mengisi Confirm, supaya error tidak muncul
    // sebelum ada yang bisa salah.
    if (_confirmController.text.isNotEmpty) {
      _confirmFieldKey.currentState?.validate();
    }
  }

  void _handleRegister() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('Registrasi berhasil')));
      // Sengaja ke '/login', bukan '/home': user harus login dulu setelah
      // daftar.
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const AuthHeader(
                    title: 'Create Account',
                    subtitle: 'Sign up to get started',
                  ),
                  const SizedBox(height: 40),
                  AuthTextField(
                    label: 'Nama',
                    icon: Icons.person,
                    controller: _nameController,
                    validator: Validators.name,
                    keyboardType: TextInputType.name,
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: 20),
                  AuthTextField(
                    label: 'Email',
                    icon: Icons.email,
                    controller: _emailController,
                    validator: Validators.email,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: 20),
                  AuthTextField(
                    label: 'Password',
                    icon: Icons.lock,
                    controller: _passwordController,
                    validator: Validators.password,
                    isPassword: true,
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: 20),
                  AuthTextField(
                    fieldKey: _confirmFieldKey,
                    label: 'Confirm Password',
                    icon: Icons.lock_outline,
                    controller: _confirmController,
                    // Baca controller, bukan parameter `value`: FormFieldState
                    // yang di-trigger dari luar (_onPasswordChanged) belum
                    // tentu bawa nilai textfield yang terbaru lewat parameter.
                    validator: (_) => Validators.confirmPassword(
                      _confirmController.text,
                      _passwordController.text,
                    ),
                    isPassword: true,
                    textInputAction: TextInputAction.done,
                  ),
                  const SizedBox(height: 30),
                  AuthButton(label: 'Register', onPressed: _handleRegister),
                  const SizedBox(height: 20),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      'Already have an account? Login',
                      style: TextStyle(color: Color(0xFF4C53A5)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
