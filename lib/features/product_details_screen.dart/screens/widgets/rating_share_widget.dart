import 'package:elite_shop/utils/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class ERatingAndShare extends StatelessWidget {
  const ERatingAndShare({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blue,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Icon(Iconsax.star5, color: Colors.amber, size: 24),
                const SizedBox(width: ESizes.spaceBtwItems / 2),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: "5.0",
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium!.apply(color: Colors.white),
                      ),

                      TextSpan(
                        text: "(199)",
                        style: Theme.of(
                          context,
                        ).textTheme.labelMedium!.apply(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.share, size: ESizes.iconsmd),
          ),
        ],
      ),
    );
  }
}
