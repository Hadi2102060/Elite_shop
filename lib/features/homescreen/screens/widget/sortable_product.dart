import 'package:elite_shop/common/gridLayout.dart';
import 'package:elite_shop/common/product_card.dart';
import 'package:elite_shop/utils/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class ESortableProducts extends StatelessWidget {
  const ESortableProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DropdownButtonFormField(
          items:
              [
                    'Name',
                    'Higher Price',
                    'Lower Price',
                    "Sale",
                    "Newest",
                    "Popularity",
                  ]
                  .map(
                    (option) =>
                        DropdownMenuItem(value: option, child: Text(option)),
                  )
                  .toList(),
          onChanged: (value) {},
          decoration: InputDecoration(prefixIcon: const Icon(Iconsax.sort)),
        ),
        const SizedBox(height: ESizes.spaceBtwSections),

        // Products
        EGridLayout(
          itemCount: 4,
          itemBuilder: (_, index) {
            return EProductCardVertical(
              productName: "Product ${index + 1}",
              productPrice: "35.00",
              discount: "25",
              brand: "Brand Name",
            );
          },
        ),
      ],
    );
  }
}
