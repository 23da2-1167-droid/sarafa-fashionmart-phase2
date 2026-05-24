import 'package:flutter/material.dart';

import '../utils/constants.dart';

class FashionBottomNav extends StatelessWidget {
  const FashionBottomNav({
    super.key,
    required this.currentIndex,
    required this.onDestinationSelected,
  });

  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background.withValues(alpha: 0.96),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Row(
        children: [
          Expanded(
            child: _BottomNavItem(
              icon: Icons.home,
              label: 'Home',
              selected: currentIndex == 0,
              onTap: () => onDestinationSelected(0),
            ),
          ),
          Expanded(
            child: _BottomNavItem(
              icon: Icons.shopping_cart,
              label: 'Cart',
              selected: currentIndex == 1,
              onTap: () => onDestinationSelected(1),
            ),
          ),
          Expanded(
            child: _BottomNavItem(
              icon: Icons.person,
              label: 'Profile',
              selected: currentIndex == 2,
              onTap: () => onDestinationSelected(2),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  const _BottomNavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.ink : AppColors.ink.withValues(alpha: 0.4);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(top: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 26,
              height: 2,
              color: selected ? AppColors.rose : Colors.transparent,
            ),
            const SizedBox(height: 10),
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 4),
            Text(
              label.toUpperCase(),
              style: TextStyle(
                color: color,
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
