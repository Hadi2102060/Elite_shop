import 'package:flutter/material.dart';

class ECircularContainer extends StatelessWidget {
  const ECircularContainer({
    super.key,
    this.width,
    this.height,
    this.radius,
    this.padding = 0,
    this.child,
    this.margin,
    this.backgroundColor = Colors.blue,
    this.shape = BoxShape.circle,
    this.borderRadius,
  });

  final double? width;
  final double? height;
  final double? radius;
  final double? padding;
  final Widget? child;
  final EdgeInsets? margin;
  final Color backgroundColor;
  final BoxShape shape;
  final BorderRadiusGeometry? borderRadius;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      width: width,
      height: height ?? width,
      padding: padding != null ? EdgeInsets.all(padding!) : EdgeInsets.zero,
      margin: margin,
      decoration: BoxDecoration(
        shape: shape,
        borderRadius: shape == BoxShape.rectangle
            ? (borderRadius ?? BorderRadius.circular(radius ?? 20))
            : null,
        color: backgroundColor,
      ),
      child: child,
    );
  }
}
