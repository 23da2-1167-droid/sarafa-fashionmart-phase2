import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart'; // 1. Firebase Auth இம்போர்ட் செய்யப்பட்டது

import '../providers/fashion_store_scope.dart';
import '../utils/constants.dart';
import '../widgets/app_text_field.dart';
import '../widgets/custom_button.dart';
import 'info_screen.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _agreeToTerms = true;

  // லோடிங் ஸ்டேட்டைக் கண்காணிக்க
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // 2. Firebase ரெஜிஸ்ட்ரேஷன் பங்க்ஷன் (Async ஆக மாற்றப்பட்டுள்ளது)
  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    // விதிமுறைகளை ஏற்கவில்லை என்றால் தடுத்தல்
    if (!_agreeToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please agree to the Terms of Service and Privacy Policy.',
          ),
          backgroundColor: AppColors.danger,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true; // லோடிங் ஆன்
    });

    try {
      // Firebase-ல் புதிய கணக்கு உருவாக்குதல்
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: _emailController.text.trim(),
            password: _passwordController.text,
          );

      // ஒருவேளை பயனரின் பெயரை Firebase ப்ரொஃபைலில் அப்டேட் செய்ய விரும்பினால்
      await userCredential.user?.updateDisplayName(_nameController.text.trim());

      // உள்ளூர் ஸ்டோர் ப்ரோவைடருக்கு டேட்டாவை அனுப்புதல்
      // ignore: use_build_context_synchronously
      final store = FashionStoreScope.of(context);
      store.register(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      if (mounted) {
        // வெற்றிகரமாக முடிந்ததும் ஹோம் ஸ்கிரீனுக்கு அழைத்துச் செல்லுதல்
        Navigator.of(
          context,
        ).pushNamedAndRemoveUntil(AppRoutes.home, (route) => false);
      }
    } on FirebaseAuthException catch (e) {
      String errorMessage = 'Registration failed. Please try again.';

      if (e.code == 'weak-password') {
        errorMessage = 'The password provided is too weak.';
      } else if (e.code == 'email-already-in-use') {
        errorMessage = 'The account already exists for that email.';
      } else if (e.code == 'invalid-email') {
        errorMessage = 'The email address is not valid.';
      }

      if (mounted) {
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
          _isLoading = false; // லோடிங் ஆஃப்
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
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'NEW MEMBER',
                  style: TextStyle(
                    color: AppColors.rose,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 4,
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Create Account',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.w300,
                    color: AppColors.ink,
                    height: 0.95,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Text(
                      'Already a member? ',
                      style: TextStyle(fontSize: 16, color: AppColors.muted),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.of(
                        context,
                      ).pushReplacementNamed(AppRoutes.login),
                      child: const Text(
                        'Sign In',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.rose,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.rose,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 56),
                AppTextField(
                  label: 'Full Name',
                  controller: _nameController,
                  hintText: 'Aisha Rahman',
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 34),
                AppTextField(
                  label: 'Email Address',
                  controller: _emailController,
                  hintText: 'you@email.com',
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your email';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 34),
                AppTextField(
                  label: 'Password',
                  controller: _passwordController,
                  hintText: '••••••••••',
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.trim().length < 6) {
                      return 'Use at least 6 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 34),
                AppTextField(
                  label: 'Confirm Password',
                  controller: _confirmPasswordController,
                  hintText: '••••••••••',
                  obscureText: true,
                  validator: (value) {
                    if (value != _passwordController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 34),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Transform.translate(
                      offset: const Offset(-10, 0),
                      child: Checkbox(
                        value: _agreeToTerms,
                        onChanged: (value) {
                          setState(() {
                            _agreeToTerms = value ?? false;
                          });
                        },
                        side: const BorderSide(color: Color(0xFFBEB8AF)),
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero,
                        ),
                        activeColor: AppColors.rose,
                        checkColor: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 2),
                    const Expanded(
                      child: Text(
                        'I agree to the Terms of Service and Privacy Policy.',
                        style: TextStyle(
                          fontSize: 15,
                          height: 1.6,
                          color: AppColors.muted,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),

                // 3. லோடிங் நடக்கும் போது ஸ்பின்னர், இல்லையெனில் பட்டன் காட்டும் அமைப்பு
                _isLoading
                    ? const Center(
                        child: CircularProgressIndicator(color: AppColors.rose),
                      )
                    : FashionButton(
                        label: 'Create Account',
                        onPressed: _register,
                      ),

                const SizedBox(height: 34),
                const Row(
                  children: [
                    Expanded(
                      child: Divider(color: Color(0x22B5B0A7), height: 1),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 14),
                      child: Text(
                        'OR SIGN UP WITH',
                        style: TextStyle(
                          color: Color(0xFFBDB0B7),
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2.8,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Divider(color: Color(0x22B5B0A7), height: 1),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pushNamed(
                          AppRoutes.info,
                          arguments: const InfoScreenArgs(
                            title: 'Apple Sign Up',
                            body:
                                'Apple sign-in will be available in a future update. Please create an account using your email for now.',
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size.fromHeight(56),
                          side: const BorderSide(color: Color(0x22B5B0A7)),
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                          ),
                          backgroundColor: AppColors.background,
                        ),
                        child: const Text(
                          'APPLE',
                          style: TextStyle(
                            color: AppColors.ink,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 3,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pushNamed(
                          AppRoutes.info,
                          arguments: const InfoScreenArgs(
                            title: 'Google Sign Up',
                            body:
                                'Google sign-in will be available in a future update. Please create an account using your email for now.',
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size.fromHeight(56),
                          side: const BorderSide(color: Color(0x22B5B0A7)),
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                          ),
                          backgroundColor: AppColors.background,
                        ),
                        child: const Text(
                          'GOOGLE',
                          style: TextStyle(
                            color: AppColors.ink,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 3,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 44),
                const Text(
                  '© 2024 ELITE FASHIONMART. ALL RIGHTS RESERVED.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFFBDB0B7),
                    fontSize: 10,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
