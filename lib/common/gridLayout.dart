import 'package:elite_shop/utils/sizes.dart';
import 'package:flutter/material.dart';

class EGridLayout extends StatelessWidget {
  const EGridLayout({
    super.key,
    required this.itemCount,
    this.mainAxisExtent = 270, // ✅ Changed from 290 to 270 to fix overflow
    required this.itemBuilder,
    this.physics,
    this.padding = EdgeInsets.zero,
  });

  final int itemCount;
  final double? mainAxisExtent;
  final Widget? Function(BuildContext, int) itemBuilder;
  final ScrollPhysics? physics;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: itemCount,
      shrinkWrap: false, // ✅ Changed to false
      padding: padding,
      physics:
          physics ?? const BouncingScrollPhysics(), // ✅ Added proper physics
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: mainAxisExtent ?? 270,
        crossAxisSpacing: ESizes.gridViewSpacing,
        mainAxisSpacing: ESizes.gridViewSpacing,
      ),
      itemBuilder: itemBuilder,
    );
  }
}
