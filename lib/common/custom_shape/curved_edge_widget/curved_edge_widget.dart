import 'package:elite_shop/common/custom_shape/curved_edge_widget/curved_edge.dart';
import 'package:flutter/material.dart';

class ECurvedEdgeWidget extends StatelessWidget {
  const ECurvedEdgeWidget({super.key, required this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return ClipPath(clipper: ECustomCurvedEdges(), child: child);
  }
}
