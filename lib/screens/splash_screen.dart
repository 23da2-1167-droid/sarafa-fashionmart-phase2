import 'dart:async';

import 'package:flutter/material.dart';

import '../utils/constants.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed(AppRoutes.login);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1A0A12), Color(0xFF3B1828), Color(0xFF0E0608)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Decorative corner accents
              Positioned(
                top: 20,
                left: 20,
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: const BoxDecoration(
                    border: Border(
                      top: BorderSide(color: Color(0x559B3B5C), width: 1),
                      left: BorderSide(color: Color(0x559B3B5C), width: 1),
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 20,
                right: 20,
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Color(0x559B3B5C), width: 1),
                      right: BorderSide(color: Color(0x559B3B5C), width: 1),
                    ),
                  ),
                ),
              ),
              const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'ELITE',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 48,
                        fontWeight: FontWeight.w300,
                        letterSpacing: 12,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'FASHIONMART',
                      style: TextStyle(
                        color: Color(0xFF9B3B5C),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 8,
                      ),
                    ),
                    SizedBox(height: 20),
                    SizedBox(
                      width: 160,
                      child: Divider(color: Color(0x669B3B5C), height: 1),
                    ),
                    SizedBox(height: 20),
                    Text(
                      'CURATED WOMEN\'S FASHION',
                      style: TextStyle(
                        color: Color(0xFF9A7A84),
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 4,
                      ),
                    ),
                    SizedBox(height: 72),
                    SizedBox(
                      width: 160,
                      child: LinearProgressIndicator(
                        backgroundColor: Color(0x22FFFFFF),
                        valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF9B3B5C)),
                        minHeight: 1,
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'LOADING',
                      style: TextStyle(
                        color: Color(0xFF9B3B5C),
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
