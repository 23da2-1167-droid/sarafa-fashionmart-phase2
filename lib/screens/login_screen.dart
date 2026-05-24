import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart'; // 1. Firebase Auth-ஐ இம்போர்ட் செய்யவும்

import '../providers/fashion_store_scope.dart';
import '../utils/constants.dart';
import 'info_screen.dart';
import '../widgets/app_text_field.dart';
import '../widgets/custom_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(
    text: 'aisha@sarafafashionmart.com',
  );
  final _passwordController = TextEditingController(text: 'sarafa2024');

  // லோடிங் ஸ்டேட்டைக் கண்காணிக்க
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // 2. Firebase லாகின் பங்க்ஷன் (Async ஆக மாற்றப்பட்டுள்ளது)
  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true; // லோடிங் ஸ்பின்னர் ஆன் செய்கிறது
    });

    try {
      // Firebase Authentication மூலம் லாகின் செய்தல்
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      // லாகின் வெற்றியடைந்தால், உங்கள் ஸ்டோருக்கு அந்த யூசர் டேட்டாவை அனுப்பலாம்
      // ignore: use_build_context_synchronously
      final store = FashionStoreScope.of(context);
      store.login(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      if (mounted) {
        // ஹோம் ஸ்கிரீனுக்கு அழைத்துச் செல்லுதல்
        Navigator.of(
          context,
        ).pushNamedAndRemoveUntil(AppRoutes.home, (route) => false);
      }
    } on FirebaseAuthException catch (e) {
      // எர்ரர் மெசேஜ்களை கையாளுதல்
      String errorMessage = 'An error occurred. Please try again.';
      if (e.code == 'user-not-found') {
        errorMessage = 'No user found for that email.';
      } else if (e.code == 'wrong-password') {
        errorMessage = 'Wrong password provided for that user.';
      } else if (e.code == 'invalid-email') {
        errorMessage = 'The email address is badly formatted.';
      }

      if (mounted) {
        // பயனர் திரையில் எர்ரர் மெசேஜ் காட்டுதல்
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            backgroundColor: AppColors.danger,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString()),
            backgroundColor: AppColors.danger,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false; // லோடிங் ஸ்பின்னர் ஆஃப் செய்கிறது
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'ELITE',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 4,
                            color: AppColors.ink,
                          ),
                        ),
                        Text(
                          'FASHIONMART',
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 3,
                            color: AppColors.rose,
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 36,
                        minHeight: 36,
                      ),
                      onPressed: () =>
                          Navigator.of(context).pushNamed(AppRoutes.cart),
                      icon: const Icon(
                        Icons.shopping_bag_outlined,
                        color: AppColors.ink,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 64),
                const Text(
                  'WELCOME BACK',
                  style: TextStyle(
                    color: AppColors.rose,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 4,
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Sign In',
                  style: TextStyle(
                    fontSize: 52,
                    fontWeight: FontWeight.w300,
                    color: AppColors.ink,
                    height: 0.92,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 64),
                AppTextField(
                  label: 'Email Address',
                  controller: _emailController,
                  hintText: 'you@sarafafashionmart.com',
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your email';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 36),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'PASSWORD',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.6,
                        color: AppColors.ink,
                      ),
                    ),
                    Text(
                      'FORGOT?',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.4,
                        color: Color(0xFFBDB0B7),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  style: const TextStyle(fontSize: 16, color: AppColors.ink),
                  validator: (value) {
                    if (value == null || value.trim().length < 4) {
                      return 'Please enter a valid password';
                    }
                    return null;
                  },
                  decoration: const InputDecoration(
                    hintText: '••••••••••••',
                    hintStyle: TextStyle(color: Color(0xFFD7D0D4)),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: AppColors.border),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: AppColors.rose, width: 1.5),
                    ),
                    errorBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: AppColors.danger),
                    ),
                  ),
                ),
                const SizedBox(height: 56),

                // 3. லோடிங் நடக்கும் போது ஸ்பின்னர், இல்லையெனில் பட்டன் காட்டும் அமைப்பு
                _isLoading
                    ? const Center(
                        child: CircularProgressIndicator(color: AppColors.rose),
                      )
                    : FashionButton(label: 'Sign In', onPressed: _login),

                const SizedBox(height: 32),
                const Row(
                  children: [
                    Expanded(child: Divider(color: Color(0x22B5B0A7))),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 14),
                      child: Text(
                        'OR',
                        style: TextStyle(
                          color: Color(0xFFBDB0B7),
                          fontWeight: FontWeight.w700,
                          letterSpacing: 4,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    Expanded(child: Divider(color: Color(0x22B5B0A7))),
                  ],
                ),
                const SizedBox(height: 28),
                FashionButton(
                  label: 'Create Account',
                  variant: FashionButtonVariant.secondary,
                  onPressed: () {
                    Navigator.of(context).pushNamed(AppRoutes.registration);
                  },
                ),
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pushNamed(
                        AppRoutes.info,
                        arguments: const InfoScreenArgs(
                          title: 'Privacy Policy',
                          body:
                              'At Sarafa Fashionmart, your privacy matters. We only collect information necessary to provide you with a personalised shopping experience. Your data is never sold to third parties.',
                        ),
                      ),
                      child: const Text(
                        'Privacy',
                        style: TextStyle(color: AppColors.muted),
                      ),
                    ),
                    TextButton(
                      onPressed: () => Navigator.of(context).pushNamed(
                        AppRoutes.info,
                        arguments: const InfoScreenArgs(
                          title: 'Terms of Service',
                          body:
                              'By using Sarafa Fashionmart, you agree to our terms of service. All purchases are subject to our return and exchange policy. Items must be returned within 30 days in original condition.',
                        ),
                      ),
                      child: const Text(
                        'Terms',
                        style: TextStyle(color: AppColors.muted),
                      ),
                    ),
                    TextButton(
                      onPressed: () => Navigator.of(context).pushNamed(
                        AppRoutes.info,
                        arguments: const InfoScreenArgs(
                          title: 'Support',
                          body:
                              'Need help? Our customer care team is available 7 days a week. Reach us via the in-app chat or email support@sarafafashionmart.com for assistance with orders, returns, and more.',
                        ),
                      ),
                      child: const Text(
                        'Support',
                        style: TextStyle(color: AppColors.muted),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
