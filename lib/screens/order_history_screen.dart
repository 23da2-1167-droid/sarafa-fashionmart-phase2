import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../utils/constants.dart';
import '../utils/helpers.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        centerTitle: true,
        title: const Column(
          children: [
            Text(
              'ELITE',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, letterSpacing: 4, color: AppColors.ink),
            ),
            Text(
              'FASHIONMART',
              style: TextStyle(fontSize: 7, fontWeight: FontWeight.w600, letterSpacing: 3, color: AppColors.rose),
            ),
          ],
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.ink),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('orders')
            .where('userId', isEqualTo: user?.uid ?? '')
            .orderBy('createdAt', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          // Loading state
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.rose),
            );
          }

          // Error state
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error_outline, size: 48, color: AppColors.muted),
                    const SizedBox(height: 16),
                    Text(
                      'Could not load orders.\n${snapshot.error}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: AppColors.muted),
                    ),
                  ],
                ),
              ),
            );
          }

          final docs = snapshot.data?.docs ?? [];

          // Empty state
          if (docs.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 72,
                      height: 72,
                      decoration: const BoxDecoration(
                        color: AppColors.surfaceContainerLow,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.receipt_long_outlined, size: 36, color: AppColors.muted),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'NO ORDERS YET',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 3,
                        color: AppColors.muted,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Your order history will appear\nhere once you shop.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 15, color: AppColors.muted, height: 1.6),
                    ),
                    const SizedBox(height: 28),
                    ElevatedButton(
                      onPressed: () => Navigator.of(context).pushNamedAndRemoveUntil(
                        AppRoutes.home, (route) => false),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.rose,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                      ),
                      child: const Text(
                        'START SHOPPING',
                        style: TextStyle(fontWeight: FontWeight.w700, letterSpacing: 2),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          // Orders list
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
            children: [
              const Text(
                'PAST ORDERS',
                style: TextStyle(
                  color: AppColors.rose,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 4,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Order History',
                style: TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.w300,
                  fontStyle: FontStyle.italic,
                  color: AppColors.ink,
                ),
              ),
              Text(
                '${docs.length} order${docs.length == 1 ? '' : 's'} placed',
                style: const TextStyle(fontSize: 14, color: AppColors.muted),
              ),
              const SizedBox(height: 24),
              ...docs.map((doc) {
                final data = doc.data() as Map<String, dynamic>;
                return _OrderCard(orderId: doc.id, data: data);
              }),
            ],
          );
        },
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.orderId, required this.data});

  final String orderId;
  final Map<String, dynamic> data;

  String _formatDate(dynamic timestamp) {
    if (timestamp == null) return 'Processing...';
    if (timestamp is Timestamp) {
      final dt = timestamp.toDate();
      const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
                      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
      return '${dt.day} ${months[dt.month - 1]} ${dt.year}';
    }
    return 'Processing...';
  }

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'delivered': return const Color(0xFF2B6C4A);
      case 'shipped':   return const Color(0xFF1565C0);
      case 'cancelled': return AppColors.danger;
      default:          return AppColors.rose;
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = (data['items'] as List<dynamic>?) ?? [];
    final total = (data['total'] as num?)?.toDouble() ?? 0.0;
    final status = (data['status'] as String?) ?? 'Confirmed';
    final createdAt = data['createdAt'];
    final shortId = orderId.length > 8 ? orderId.substring(0, 8).toUpperCase() : orderId.toUpperCase();

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Order header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.border)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ORDER #$shortId',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.8,
                        color: AppColors.muted,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _formatDate(createdAt),
                      style: const TextStyle(fontSize: 13, color: AppColors.ink),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  color: _statusColor(status),
                  child: Text(
                    status.toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Order items
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: items.take(3).map<Widget>((item) {
                final itemMap = item as Map<String, dynamic>;
                final name = itemMap['productName'] as String? ?? 'Product';
                final qty = itemMap['quantity'] as int? ?? 1;
                final lineTotal = (itemMap['lineTotal'] as num?)?.toDouble() ?? 0.0;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          '$name  ×  $qty',
                          style: const TextStyle(fontSize: 13, color: AppColors.ink),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        formatCurrency(lineTotal),
                        style: const TextStyle(fontSize: 13, color: AppColors.muted),
                      ),
                    ],
                  ),
                );
              }).toList()
              ..addAll(items.length > 3
                ? [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(
                        '+ ${items.length - 3} more item${items.length - 3 == 1 ? '' : 's'}',
                        style: const TextStyle(fontSize: 12, color: AppColors.muted),
                      ),
                    )
                  ]
                : []),
            ),
          ),

          // Order total footer
          Container(
            margin: const EdgeInsets.fromLTRB(18, 10, 18, 18),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: AppColors.surfaceContainerHigh,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'ORDER TOTAL',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.8,
                    color: AppColors.muted,
                  ),
                ),
                Text(
                  formatCurrency(total),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.rose,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}