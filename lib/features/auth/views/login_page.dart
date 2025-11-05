import 'package:flutter/material.dart';
import 'package:worx_companion/features/auth/controllers/login_controller.dart';

import 'package:worx_companion/features/widgets/custom_button.dart';
import 'package:worx_companion/features/widgets/custom_text_field.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  late LoginController _controller;

  bool _isLoading = false;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _controller = LoginController(
      usernameController: _usernameController,
      passwordController: _passwordController,
      formKey: _formKey,
    );
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }


  void _toggleLoading() {
    setState(() => _isLoading = !_isLoading);
  }

  Future<void> _onLoginPressed() async {
    // trigger controller；
    await _controller.onLoginPressed(context, _toggleLoading);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold (
      appBar: AppBar( centerTitle: true,),
      body:Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        //Welcome
                        Text('Welcome to Worx Companion', textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineSmall),
                        const SizedBox(height: 8,),
                        //Banner
                        Text('Sign In to Continue', textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyMedium,),
                        const SizedBox(height: 32,),
                        //user namename
                        CustomTextField(controller: _usernameController, label: 'Username', icon: Icons.person_outline,),
                        const SizedBox(height: 16,),
                        //user password
                        CustomTextField(
                          controller: _passwordController,
                          label: 'Password',
                          icon: Icons.lock_outline,
                          obscure: _obscurePassword,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please enter password';
                            }
                            if (value.length < 4) {
                              return 'Password must be at least 4 characters';
                            }
                            return null;
                          },
                          onSubmit: (_) => _onLoginPressed(),
                          enabled: !_isLoading,
                        ),
                        const SizedBox(height: 16,),
                        // ✅ Login button with loading state
                        CustomButton( text: 'Login', onPressed: _onLoginPressed, loading: _isLoading),
                        const SizedBox(height: 20),

                        // ✅ Forgot Password (functional)
                        Center(
                          child: TextButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Forgot password feature coming soon'),
                                ),
                              );
                            },
                            child: const Text(
                              'Forgot Password?',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFF87879D),
                              ),
                            ),
                          ),
                        ),

                        // ✅ Sign Up (functional)
                        Center(
                          child: TextButton(
                            onPressed: () {
                              // TODO: Navigate to sign up page
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Sign up feature coming soon'),
                                ),
                              );
                            },
                            child: const Text(
                              "Don't have an account? Sign Up",
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFF87879D),
                              ),
                            ),
                          ),
                        ),

                      ],
                    )
                  ),
                )
              ),
            ),
        ),
      ),
    );
  }
}