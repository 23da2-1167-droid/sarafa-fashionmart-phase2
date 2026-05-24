String formatCurrency(num value) => '\$${value.toStringAsFixed(2)}';

String initialsFor(String name) {
  final parts = name.trim().split(RegExp(r'\s+')).where((part) => part.isNotEmpty).toList();
  if (parts.isEmpty) {
    return 'U';
  }
  if (parts.length == 1) {
    return parts.first.substring(0, 1).toUpperCase();
  }
  return '${parts.first.substring(0, 1)}${parts.last.substring(0, 1)}'.toUpperCase();
}

String safeCategoryLabel(String category) {
  return category.isEmpty ? 'All' : category;
}
