import 'package:flutter/material.dart';

class ECircularColor extends StatelessWidget {
  const ECircularColor({
    super.key,
    required this.color,
    this.selected = false,
    this.size = 36,
    this.onTap,
  });

  final Color color;
  final bool selected;
  final double size;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
          border: selected
              ? Border.all(color: Theme.of(context).primaryColor, width: 3)
              : Border.all(color: Colors.grey.withOpacity(0.4), width: 1),
        ),
      ),
    );
  }
}
