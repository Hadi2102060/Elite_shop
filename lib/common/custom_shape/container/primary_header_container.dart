import 'package:elite_shop/common/custom_shape/container/circular_container.dart';
import 'package:elite_shop/common/custom_shape/curved_edge_widget/curved_edge_widget.dart';
import 'package:flutter/material.dart';

class EPrimaryHeaderContainer extends StatelessWidget {
  const EPrimaryHeaderContainer({
    super.key,
    required this.child,
    required this.height,
  });

  final Widget? child;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ECurvedEdgeWidget(
      child: Container(
        color: Colors.blue,
        padding: const EdgeInsets.all(0),
        child: SizedBox(
          height: height,
          child: Stack(
            children: [
              Positioned(
                top: -150,
                right: -250,
                child: ECircularContainer(
                  backgroundColor: Colors.white.withOpacity(0.1),
                ),
              ),
              Positioned(
                top: 100,
                right: -300,
                child: ECircularContainer(
                  backgroundColor: Colors.white.withOpacity(0.1),
                ),
              ),

              if (child != null) Positioned.fill(child: child!),
            ],
          ),
        ),
      ),
    );
  }
}
