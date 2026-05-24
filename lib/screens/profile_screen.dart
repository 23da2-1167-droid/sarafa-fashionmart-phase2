import 'package:flutter/material.dart';

import '../providers/fashion_store_scope.dart';
import '../screens/info_screen.dart';
import '../utils/constants.dart';
import '../widgets/app_text_field.dart';
import '../widgets/custom_button.dart';
import '../widgets/fashion_bottom_nav.dart';
import '../widgets/fashion_navigation_drawer.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = FashionStoreScope.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: const FashionNavigationDrawer(currentRoute: AppRoutes.profile),
      appBar: AppBar(
        backgroundColor: AppColors.background.withValues(alpha: 0.96),
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'ELITE',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
          ),
        ),
        leading: Builder(
          builder: (context) => IconButton(
            onPressed: () => Scaffold.of(context).openDrawer(),
            icon: const Icon(Icons.menu),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.cart),
            icon: const Icon(Icons.shopping_bag_outlined),
          ),
        ],
      ),
      bottomNavigationBar: FashionBottomNav(
        currentIndex: 2,
        onDestinationSelected: (index) {
          switch (index) {
            case 0:
              Navigator.of(context).pushReplacementNamed(AppRoutes.home);
              break;
            case 1:
              Navigator.of(context).pushReplacementNamed(AppRoutes.cart);
              break;
          }
        },
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
        children: [
          _ProfileAvatar(
            name: store.user.name,
            onEdit: () => _openEditProfile(context),
          ),
          const SizedBox(height: 24),
          const Text(
            'ELITE MEMBER',
            style: TextStyle(
              color: AppColors.rose,
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 3,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            store.user.name,
            style: const TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.w400,
              color: AppColors.ink,
              height: 0.95,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            store.user.email,
            style: const TextStyle(fontSize: 18, color: AppColors.muted),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: 128,
            child: FashionButton(
              label: 'EDIT PROFILE',
              onPressed: () => _openEditProfile(context),
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: 160,
            child: FashionButton(
              label: 'ORDER HISTORY',
              variant: FashionButtonVariant.secondary,
              onPressed: () =>
                  Navigator.of(context).pushNamed(AppRoutes.orderHistory),
            ),
          ),
          const SizedBox(height: 34),
          Container(
            width: double.infinity,
            color: AppColors.surfaceContainerLow,
            padding: const EdgeInsets.fromLTRB(22, 28, 22, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: Text(
                    'Style Advisor',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w400,
                      color: AppColors.ink,
                      height: 1.0,
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                const Text(
                  'Your aesthetic profile is currently set to \'Feminine Classic\'. We\'ve reserved three pieces from the upcoming \'Obscura\' collection based on your history.',
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.85,
                    color: AppColors.muted,
                  ),
                ),
                const SizedBox(height: 44),
                Row(
                  children: [
                    const Expanded(
                      child: _ProfileMetric(
                        label: 'LOYALTY POINTS',
                        value: '14,200',
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: _ProfileMetric(
                        label: 'TIER STATUS',
                        value: store.user.membershipTier.contains('Premium')
                            ? 'Rose'
                            : store.user.membershipTier,
                        valueColor: AppColors.rose,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Container(
            color: AppColors.ink,
            padding: const EdgeInsets.fromLTRB(22, 22, 22, 20),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'My Wishlist',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '24',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 42,
                        fontWeight: FontWeight.w500,
                        height: 1.0,
                      ),
                    ),
                  ],
                ),
                Icon(Icons.person_outline, color: Colors.white, size: 32),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Container(
            color: AppColors.surfaceContainerHigh,
            padding: const EdgeInsets.fromLTRB(22, 22, 22, 20),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Saved Styles',
                      style: TextStyle(
                        color: AppColors.ink,
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '08',
                      style: TextStyle(
                        color: AppColors.ink,
                        fontSize: 42,
                        fontWeight: FontWeight.w400,
                        height: 1.0,
                      ),
                    ),
                  ],
                ),
                Icon(Icons.favorite, color: AppColors.ink, size: 32),
              ],
            ),
          ),
          const SizedBox(height: 36),
          _SettingsRow(
            label: 'Shipping Addresses',
            onTap: () => Navigator.of(context).pushNamed(
              AppRoutes.info,
              arguments: const InfoScreenArgs(
                title: 'Shipping Addresses',
                body:
                    'Your preferred delivery address, saved for fast checkout and premium shipping updates.',
              ),
            ),
          ),
          _SettingsRow(
            label: 'Payment Methods',
            onTap: () => Navigator.of(context).pushNamed(
              AppRoutes.info,
              arguments: const InfoScreenArgs(
                title: 'Payment Methods',
                body:
                    'Manage the cards and billing profiles saved for fast checkout at Sarafa Fashionmart.',
              ),
            ),
          ),
          _SettingsRow(
            label: 'Measurement Profile',
            onTap: () => Navigator.of(context).pushNamed(
              AppRoutes.info,
              arguments: const InfoScreenArgs(
                title: 'Measurement Profile',
                body:
                    'Store your size preferences and tailoring notes for a cleaner fit recommendation flow.',
              ),
            ),
          ),
          _SettingsRow(
            label: 'Logout',
            isDanger: true,
            onTap: () {
              store.logout();
              Navigator.of(
                context,
              ).pushNamedAndRemoveUntil(AppRoutes.login, (route) => false);
            },
          ),
        ],
      ),
    );
  }

  Future<void> _openEditProfile(BuildContext context) async {
    final store = FashionStoreScope.of(context);
    final nameController = TextEditingController(text: store.user.name);
    final emailController = TextEditingController(text: store.user.email);
    final formKey = GlobalKey<FormState>();

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.background,
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(sheetContext).viewInsets.bottom + 20,
          ),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Edit Profile',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 20),
                AppTextField(
                  label: 'Name',
                  controller: nameController,
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Enter your name'
                      : null,
                ),
                const SizedBox(height: 18),
                AppTextField(
                  label: 'Email',
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Enter your email'
                      : null,
                ),
                const SizedBox(height: 20),
                FashionButton(
                  label: 'SAVE CHANGES',
                  onPressed: () {
                    if (!formKey.currentState!.validate()) {
                      return;
                    }
                    store.updateProfile(
                      name: nameController.text.trim(),
                      email: emailController.text.trim(),
                    );
                    Navigator.of(sheetContext).pop();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ProfileMetric extends StatelessWidget {
  const _ProfileMetric({
    required this.label,
    required this.value,
    this.valueColor = AppColors.ink,
  });

  final String label;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w800,
            letterSpacing: 2.2,
            color: AppColors.muted,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: valueColor,
          ),
        ),
      ],
    );
  }
}

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({
    required this.label,
    required this.onTap,
    this.isDanger = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool isDanger;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: AppColors.ink.withValues(alpha: 0.06),
              width: 1,
            ),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label.toUpperCase(),
                style: TextStyle(
                  fontSize: 12,
                  letterSpacing: 1.6,
                  fontWeight: FontWeight.w600,
                  color: isDanger ? AppColors.danger : AppColors.ink,
                ),
              ),
            ),
            Icon(
              isDanger ? Icons.logout : Icons.chevron_right,
              color: isDanger ? AppColors.danger : AppColors.ink,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileAvatar extends StatelessWidget {
  const _ProfileAvatar({required this.name, required this.onEdit});

  final String name;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        Container(
          width: 130,
          height: 130,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.rose, width: 3),
            color: AppColors.surface,
          ),
          child: ClipOval(
            child: Image.asset(
              AppAssets.profile,
              width: 130,
              height: 130,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: AppColors.surface,
                  child: Center(
                    child: Text(
                      _initials(name),
                      style: const TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.w300,
                        color: AppColors.rose,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        GestureDetector(
          onTap: onEdit,
          child: Container(
            width: 34,
            height: 34,
            decoration: const BoxDecoration(
              color: AppColors.rose,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.edit, color: Colors.white, size: 16),
          ),
        ),
      ],
    );
  }

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return 'U';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }
}
