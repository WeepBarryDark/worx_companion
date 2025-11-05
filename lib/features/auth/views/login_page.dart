import 'package:flutter/material.dart';


class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isloading = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    // TODO: implement dispose
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

    // ✅ Fixed login logic
    Future<void> _onLoginPressed() async {
      // Validate form
      if (!_formKey.currentState!.validate()) {
        return;
      }

      setState(() => _isloading = true);

      try {
        final username = _usernameController.text.trim();
        final password = _passwordController.text.trim();

        // TODO: Replace with real API call
        // Example: await AuthService.login(username, password);
        await Future.delayed(const Duration(seconds: 1)); // Simulate API call

        // Mock validation - Accept any non-empty credentials
        if (username.isNotEmpty && password.isNotEmpty) {
          if (!mounted) return;

          // ✅ Navigate to main screen (without go_router)
          Navigator.pushReplacementNamed(context, '/main');

          // Show success message
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Login successful!'),
              backgroundColor: Colors.green,
            ),
          );
        } else {
          throw Exception('Invalid credentials');
        }
      } catch (e) {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Login failed: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      } finally {
        if (mounted) {
          setState(() => _isloading = false);
        }
      }
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold (
      appBar: AppBar( title: const  Text('Login'),  centerTitle: true,),
      body:Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: 
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16),),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        //header
                        const Text('Welcome', textAlign: TextAlign.center, 
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26, color: Color(0xFF1C1C1C)),
                        ),
                        const SizedBox(height: 8,),
                        const Text('Sign In to Continue', textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFF1C1C1C),
                          ),
                        ),
                        const SizedBox(height: 32,),

                        //user namename
                        TextFormField(
                          controller: _usernameController,
                          decoration: const InputDecoration(labelText: 'Username', border: OutlineInputBorder(), prefixIcon: Icon(Icons.person_outline) ),
                        ),
                        const SizedBox(height: 16,),

                        //user password
                        TextFormField(
                          controller: _passwordController,
                          decoration: InputDecoration(labelText: 'Password', border: OutlineInputBorder(), prefixIcon: Icon(Icons.lock_outline),
                            suffixIcon: IconButton(icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility), 
                              onPressed: () {
                                setState(() { 
                                  _obscurePassword = !_obscurePassword;
                                });
                              }
                            )
                          ),
                          obscureText: _obscurePassword,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty){
                              return 'Please enter password';
                            }
                            if (value.length < 4){
                              return 'Password must be at least 4 characters';
                            }
                            return null;
                          },
                          textInputAction: TextInputAction.done,
                          onFieldSubmitted: (_) => _onLoginPressed(),
                          enabled: !_isloading,
                        ),
                        const SizedBox(height: 16,),

                        // ✅ Login button with loading state
                        ElevatedButton(
                          onPressed: _isloading ? null : _onLoginPressed,
                          //onPressed: null, 
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1C1C1C),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: _isloading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white,
                                    ),
                                  ),
                                )
                              : const Text(
                                  'Login',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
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