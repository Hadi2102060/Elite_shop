import 'package:elite_shop/common/icons/circular_icon.dart';
import 'package:elite_shop/features/Order_infoScreen/orderInfo.dart';
import 'package:elite_shop/utils/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class EBottomAddToCard extends StatelessWidget {
  const EBottomAddToCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: ESizes.defaultSpace,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.1),
            blurRadius: BorderRadius.only(
              topLeft: Radius.circular(ESizes.borderRadiusLg),
              topRight: Radius.circular(ESizes.borderRadiusLg),
            ).topLeft.x,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              ECircularIcon(
                icon: Iconsax.minus,
                backgroundColor: Colors.grey,
                width: 40,
                height: 40,
                color: Colors.white,
              ),

              const SizedBox(width: ESizes.spaceBtwItems),
              Text("2", style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(width: ESizes.spaceBtwItems),

              ECircularIcon(
                icon: Iconsax.add,
                backgroundColor: Colors.black,
                width: 40,
                height: 40,
                color: Colors.white,
              ),
            ],
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (builder) => const OrderInfoScreen(),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.all(ESizes.md),
              backgroundColor: Colors.blue,
              side: const BorderSide(color: Colors.black),
            ),
            child: Text("Add to Cart", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
