import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../providers/fashion_store_scope.dart';
import '../utils/constants.dart';
import '../utils/helpers.dart';
import '../widgets/custom_button.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  bool _isPlacingOrder = false;

  Future<void> _placeOrder() async {
    final store = FashionStoreScope.of(context);
    final user = FirebaseAuth.instance.currentUser;

    setState(() => _isPlacingOrder = true);

    try {
      // Build order items list for Firestore
      final List<Map<String, dynamic>> orderItems = store.cartItems.map((item) {
        return {
          'productId': item.product.id,
          'productName': item.product.name,
          'category': item.product.category,
          'price': item.product.price,
          'quantity': item.quantity,
          'lineTotal': item.lineTotal,
        };
      }).toList();

      // Save user details to Firestore (users collection)
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user?.uid ?? 'guest')
          .set({
            'name': store.user.name,
            'email': user?.email ?? store.user.email,
            // Add more user fields if needed
          }, SetOptions(merge: true));

      // Save order to Firestore
      await FirebaseFirestore.instance.collection('orders').add({
        'userId': user?.uid ?? 'guest',
        'userEmail': user?.email ?? store.user.email,
        'userName': store.user.name,
        'items': orderItems,
        'subtotal': store.cartSubtotal,
        'tax': store.cartTax,
        'total': store.cartTotal,
        'status': 'Confirmed',
        'shippingAddress': 'No. 42, Galle Road, Colombo 03, Sri Lanka',
        'paymentMethod': 'VISA **** 4242',
        'createdAt': FieldValue.serverTimestamp(),
      });

      // Clear cart after successful save
      store.checkout();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              '🎉 Order placed! Thank you for shopping with Sarafa Fashionmart.',
            ),
            backgroundColor: Color(0xFF2B6C4A),
            duration: Duration(seconds: 3),
          ),
        );
        Navigator.of(
          context,
        ).pushNamedAndRemoveUntil(AppRoutes.home, (route) => false);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to place order: [${e.toString()}'),
            backgroundColor: AppColors.danger,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isPlacingOrder = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final store = FashionStoreScope.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        centerTitle: true,
        title: const Column(
          children: [
            Text(
              'ELITE',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                letterSpacing: 4,
                color: AppColors.ink,
              ),
            ),
            Text(
              'FASHIONMART',
              style: TextStyle(
                fontSize: 7,
                fontWeight: FontWeight.w600,
                letterSpacing: 3,
                color: AppColors.rose,
              ),
            ),
          ],
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.ink),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'CHECKOUT',
              style: TextStyle(
                color: AppColors.rose,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 4,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Order Summary',
              style: TextStyle(
                fontSize: 38,
                fontWeight: FontWeight.w300,
                fontStyle: FontStyle.italic,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(height: 24),

            // Cart items list
            ...store.cartItems.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        '${item.product.name}  ×  ${item.quantity}',
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.ink,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      formatCurrency(item.lineTotal),
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.ink,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Order totals card
            Container(
              width: double.infinity,
              color: AppColors.surfaceContainerLow,
              padding: const EdgeInsets.all(22),
              child: Column(
                children: [
                  _CheckoutRow(
                    label: 'Subtotal',
                    value: formatCurrency(store.cartSubtotal),
                  ),
                  const SizedBox(height: 12),
                  const _CheckoutRow(label: 'Shipping', value: 'Free'),
                  const SizedBox(height: 12),
                  _CheckoutRow(
                    label: 'Tax (8%)',
                    value: formatCurrency(store.cartTax),
                  ),
                  const Divider(height: 28, color: AppColors.border),
                  _CheckoutRow(
                    label: 'Total',
                    value: formatCurrency(store.cartTotal),
                    isTotal: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // Shipping address
            const Text(
              'SHIPPING ADDRESS',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 3,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              color: AppColors.surfaceContainerLow,
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        store.user.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.ink,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        color: AppColors.rose,
                        child: const Text(
                          'DEFAULT',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'No. 42, Galle Road\nColombo 03, Sri Lanka',
                    style: TextStyle(
                      fontSize: 15,
                      color: AppColors.muted,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // Payment method
            const Text(
              'PAYMENT METHOD',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 3,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              color: AppColors.surfaceContainerLow,
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 32,
                    color: AppColors.ink,
                    alignment: Alignment.center,
                    child: const Text(
                      'VISA',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Text(
                    '**** **** **** 4242',
                    style: TextStyle(
                      fontSize: 15,
                      color: AppColors.ink,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            const Row(
              children: [
                Icon(Icons.lock_outline, size: 14, color: AppColors.muted),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'SECURE CHECKOUT · YOUR DATA IS PROTECTED',
                    style: TextStyle(
                      fontSize: 10,
                      letterSpacing: 1.2,
                      color: AppColors.muted,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Place Order button
            _isPlacingOrder
                ? const Center(
                    child: CircularProgressIndicator(color: AppColors.rose),
                  )
                : FashionButton(label: 'CONFIRM ORDER', onPressed: _placeOrder),
            const SizedBox(height: 12),
            FashionButton(
              label: 'BACK TO BAG',
              variant: FashionButtonVariant.secondary,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}

class _CheckoutRow extends StatelessWidget {
  const _CheckoutRow({
    required this.label,
    required this.value,
    this.isTotal = false,
  });

  final String label;
  final String value;
  final bool isTotal;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label.toUpperCase(),
          style: TextStyle(
            fontSize: isTotal ? 14 : 11,
            fontWeight: FontWeight.w700,
            letterSpacing: isTotal ? 1.2 : 1.8,
            color: isTotal ? AppColors.ink : AppColors.muted,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 22 : 14,
            fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
            color: isTotal ? AppColors.rose : AppColors.ink,
          ),
        ),
      ],
    );
  }
}
