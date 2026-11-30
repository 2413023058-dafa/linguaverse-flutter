import 'package:flutter/material.dart';

/// Komponen Filter Chip Kategori Material 3
class CategoryChipWidget extends StatelessWidget {
  final String category;
  final bool isSelected;
  final ValueChanged<bool> onSelected;

  const CategoryChipWidget({
    super.key,
    required this.category,
    required this.isSelected,
    required this.onSelected,
  });

  IconData _getCategoryIcon(String cat) {
    switch (cat) {
      case 'Umum':
        return Icons.public;
      case 'Akademik':
        return Icons.school;
      case 'Sains':
        return Icons.science;
      case 'Medis':
        return Icons.medical_services;
      case 'Teknologi':
        return Icons.computer;
      default:
        return Icons.category;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final icon = _getCategoryIcon(category);

    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: FilterChip(
        avatar: Icon(
          icon,
          size: 16,
          color: isSelected ? theme.colorScheme.onPrimary : theme.colorScheme.primary,
        ),
        label: Text(category),
        selected: isSelected,
        onSelected: onSelected,
        selectedColor: theme.colorScheme.primary,
        checkmarkColor: theme.colorScheme.onPrimary,
        labelStyle: TextStyle(
          color: isSelected ? theme.colorScheme.onPrimary : theme.colorScheme.onSurface,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
          fontSize: 13,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: isSelected
                ? theme.colorScheme.primary
                : theme.colorScheme.outlineVariant,
          ),
        ),
      ),
    );
  }
}
