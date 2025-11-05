import 'package:flutter/material.dart';
import 'package:worx_companion/core/constants/app_routes.dart';
import 'package:worx_companion/core/theme/app_theme.dart';

class LoginController {
  final TextEditingController usernameController;
  final TextEditingController passwordController;
  final GlobalKey<FormState> formKey;
  bool isLoading = false;

  LoginController({
    required this.usernameController,
    required this.passwordController,
    required this.formKey,
  });

  Future<void> onLoginPressed(BuildContext context, VoidCallback setLoading) async {
    if (!formKey.currentState!.validate()) return;

    setLoading(); // Notice UI changes loading status

    try {
      final username = usernameController.text.trim();
      final password = passwordController.text.trim();

      await Future.delayed(const Duration(seconds: 1)); // API

      if (username.isNotEmpty && password.isNotEmpty) {
        if (context.mounted) {
          Navigator.pushReplacementNamed(context, AppRoutes.dahsboard);

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Login successful!'),
              backgroundColor: AppTheme.success, 
            ),
          );
        }
      } else {
        throw Exception('Invalid credentials');
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Login failed: ${e.toString()}'),
            backgroundColor: AppTheme.danger, 
          ),
        );
      }
    } finally {
      setLoading(); // resume loading status
    }
  }
}