
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'login_screen.dart';
import 'services/auth_service.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {

  // TextFields ka data read karne ke liye
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // Auth Service
  final AuthService _authService = AuthService();

  // Loading state
  bool isLoading = false;

  // Password show / hide
  bool isPasswordVisible = false;

  // Signup functionality
  Future<void> signup() async {

    String name = nameController.text.trim();
    String email = emailController.text.trim();
    String password = passwordController.text;

    if (name.isEmpty || email.isEmpty || password.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all fields'),
        ),
      );

    } else if (!email.contains('@')) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid email'),
        ),
      );

    } else if (password.length < 6) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Password must be at least 6 characters'),
        ),
      );

    } else {

      setState(() {
        isLoading = true;
      });

      try {

        await _authService.register(
          email: email,
          password: password,
        );

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Account created successfully!'),
          ),
        );

        Navigator.pop(context);

      } on FirebaseAuthException catch (e) {

        String message = 'Signup failed. Please try again.';

        if (e.code == 'email-already-in-use') {
          message = 'This email is already registered.';
        } else if (e.code == 'invalid-email') {
          message = 'Please enter a valid email.';
        } else if (e.code == 'weak-password') {
          message = 'Please choose a stronger password.';
        }

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message),
          ),
        );

      } catch (e) {

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Something went wrong. Please try again.'),
          ),
        );

      } finally {

        if (mounted) {
          setState(() {
            isLoading = false;
          });
        }
      }
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              'assets/images/signup_background.png',
            ),
            fit: BoxFit.cover,
          ),
        ),

        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 25,
              ),

              child: Column(
                children: [

                  const SizedBox(height: 25),

                  // Diary Logo
                  Image.asset(
                    'assets/images/heart_decorations.png',
                    height: 120,
                  ),

                  const SizedBox(height: 15),

                  // Heading
                  const Text(
                    'Create Account!',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF8B3A5B),
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Start your personal diary ♡',
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFF9B536F),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Full Name
                  TextField(
                    controller: nameController,

                    decoration: InputDecoration(
                      hintText: 'Full Name',

                      prefixIcon: const Icon(
                        Icons.person_outline,
                        color: Color(0xFF9B536F),
                      ),

                      filled: true,
                      fillColor: Colors.white.withValues(
                        alpha: 0.7,
                      ),

                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: const BorderSide(
                          color: Color(0xFFF3B5D0),
                        ),
                      ),

                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: const BorderSide(
                          color: Color(0xFFD94F88),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Email
                  TextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,

                    decoration: InputDecoration(
                      hintText: 'Email Address',

                      prefixIcon: const Icon(
                        Icons.email_outlined,
                        color: Color(0xFF9B536F),
                      ),

                      filled: true,
                      fillColor: Colors.white.withValues(
                        alpha: 0.7,
                      ),

                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: const BorderSide(
                          color: Color(0xFFF3B5D0),
                        ),
                      ),

                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: const BorderSide(
                          color: Color(0xFFD94F88),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Password
                  TextField(
                    controller: passwordController,
                    obscureText: !isPasswordVisible,

                    decoration: InputDecoration(
                      hintText: 'Password',

                      prefixIcon: const Icon(
                        Icons.lock_outline,
                        color: Color(0xFF9B536F),
                      ),

                      // Password eye button
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            isPasswordVisible =
                                !isPasswordVisible;
                          });
                        },

                        icon: Icon(
                          isPasswordVisible
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,

                          color: const Color(0xFF9B536F),
                        ),
                      ),

                      filled: true,
                      fillColor: Colors.white.withValues(
                        alpha: 0.7,
                      ),

                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: const BorderSide(
                          color: Color(0xFFF3B5D0),
                        ),
                      ),

                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: const BorderSide(
                          color: Color(0xFFD94F88),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Signup Button
                  SizedBox(
                    width: double.infinity,
                    height: 55,

                    child: ElevatedButton(
                      onPressed: isLoading ? null : signup,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFD94F88),
                        foregroundColor: Colors.white,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),

                      child: isLoading
                          ? const CircularProgressIndicator(
                              color: Colors.white,
                            )
                          : const Text(
                              'Sign Up',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Login Link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      const Text(
                        'Already have an account?',
                        style: TextStyle(
                          color: Color(0xFF8B3A5B),
                        ),
                      ),

                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },

                        child: const Text(
                          'Login',
                          style: TextStyle(
                            color: Color(0xFFD94F88),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
