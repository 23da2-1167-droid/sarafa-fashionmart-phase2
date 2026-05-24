import 'package:flutter/material.dart';

import '../utils/constants.dart';

class FashionNavigationDrawer extends StatelessWidget {
  const FashionNavigationDrawer({super.key, required this.currentRoute});

  final String currentRoute;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.background,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 16),
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(24, 12, 24, 24),
              child: Text(
                'ELITE',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, letterSpacing: 1.6),
              ),
            ),
            _DrawerItem(
              label: 'Home',
              icon: Icons.home_outlined,
              selected: currentRoute == AppRoutes.home,
              onTap: () => _go(context, AppRoutes.home),
            ),
            _DrawerItem(
              label: 'Products',
              icon: Icons.grid_view_outlined,
              selected: currentRoute == AppRoutes.products,
              onTap: () => _go(context, AppRoutes.products),
            ),
            _DrawerItem(
              label: 'Cart',
              icon: Icons.shopping_cart_outlined,
              selected: currentRoute == AppRoutes.cart,
              onTap: () => _go(context, AppRoutes.cart),
            ),
            _DrawerItem(
              label: 'Profile',
              icon: Icons.person_outline,
              selected: currentRoute == AppRoutes.profile,
              onTap: () => _go(context, AppRoutes.profile),
            ),
          ],
        ),
      ),
    );
  }

  void _go(BuildContext context, String route) {
    Navigator.of(context).pop();
    if (currentRoute == route) {
      return;
    }
    Navigator.of(context).pushReplacementNamed(route);
  }
}

class _DrawerItem extends StatelessWidget {
  const _DrawerItem({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      selected: selected,
      leading: Icon(icon, color: selected ? AppColors.rose : AppColors.ink),
      title: Text(
        label,
        style: TextStyle(
          color: selected ? AppColors.rose : AppColors.ink,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
        ),
      ),
      onTap: onTap,
    );
  }
}