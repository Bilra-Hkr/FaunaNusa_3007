import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Chip filter pulau. AnimatedContainer membuat perubahan warna
/// saat dipilih terlihat halus (animasi), bukan langsung berganti.
class PulauChip extends StatelessWidget {
  const PulauChip({
    super.key,
    required this.label,
    required this.terpilih,
    required this.onTap,
  });

  final String label;
  final bool terpilih;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gelap = Theme.of(context).brightness == Brightness.dark;
    final border = gelap ? AppColors.darkBorder : AppColors.border;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        decoration: BoxDecoration(
          color: terpilih
              ? AppColors.primary
              : Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(99),
          border: Border.all(color: terpilih ? AppColors.primary : border),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: terpilih ? Colors.white : null,
          ),
        ),
      ),
    );
  }
}
