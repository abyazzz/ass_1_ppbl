import 'package:flutter/material.dart';

class OptionButton extends StatelessWidget {
  const OptionButton({
    super.key,
    required this.text,
    required this.onTap,
    required this.baseColor,
    this.isSelected = false,
    this.isAnswered = false,
    this.isCorrectOption = false,
  });

  final String text;
  final VoidCallback onTap;
  final Color baseColor;
  final bool isSelected;
  final bool isAnswered;
  final bool isCorrectOption;

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor = _resolveColor();
    final Color borderColor = isSelected ? Colors.black87 : Colors.transparent;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Material(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: borderColor, width: 1.8),
            ),
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }

  Color _resolveColor() {
    if (!isAnswered) {
      return isSelected ? _tint(baseColor, 0.18) : baseColor;
    }

    if (isCorrectOption) {
      return Colors.green.shade700;
    }

    if (isSelected && !isCorrectOption) {
      return Colors.red.shade700;
    }

    return baseColor.withValues(alpha: 0.65);
  }

  Color _tint(Color color, double amount) {
    final HSLColor hsl = HSLColor.fromColor(color);
    return hsl
        .withLightness((hsl.lightness + amount).clamp(0, 1).toDouble())
        .toColor();
  }
}
