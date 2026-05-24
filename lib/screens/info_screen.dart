import 'package:flutter/material.dart';

import '../utils/constants.dart';

class InfoScreenArgs {
  const InfoScreenArgs({required this.title, required this.body});

  final String title;
  final String body;
}

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key, required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('ELITE', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'ELITE NOTE',
            style: TextStyle(
              color: AppColors.rose,
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 3,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(fontSize: 38, fontWeight: FontWeight.w700, color: AppColors.ink),
          ),
          const SizedBox(height: 16),
          Text(
            body,
            style: const TextStyle(fontSize: 16, height: 1.6, color: AppColors.muted),
          ),
        ],
      ),
    );
  }
}