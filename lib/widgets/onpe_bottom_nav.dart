import 'package:flutter/material.dart';
import '../theme/onpe_colors.dart';

/// Barra inferior de 3 ítems con fondo tipo “pastilla” en el seleccionado.
class OnpeBottomNav extends StatelessWidget {
  const OnpeBottomNav({
    super.key,
    required this.currentIndex,
    required this.onChanged,
  });

  final int currentIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 8,
      color: Colors.white,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: _Item(
                  label: 'PRESIDENCIAL',
                  icon: Icons.how_to_vote_outlined,
                  selected: currentIndex == 0,
                  selectedColor: OnpeColors.goldLight,
                  onTap: () => onChanged(0),
                ),
              ),
              Expanded(
                child: _Item(
                  label: 'PARTICIPACIÓN',
                  icon: Icons.bar_chart_outlined,
                  selected: currentIndex == 1,
                  selectedColor: OnpeColors.goldLight,
                  onTap: () => onChanged(1),
                ),
              ),
              Expanded(
                child: _Item(
                  label: 'ACTAS',
                  icon: Icons.description_outlined,
                  selected: currentIndex == 2,
                  selectedColor: OnpeColors.goldLight,
                  onTap: () => onChanged(2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Item extends StatelessWidget {
  const _Item({
    required this.label,
    required this.icon,
    required this.selected,
    required this.selectedColor,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final Color selectedColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fg = selected ? OnpeColors.navy : Colors.grey.shade700;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: selected ? selectedColor : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 22, color: fg),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: fg,
                height: 1.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
