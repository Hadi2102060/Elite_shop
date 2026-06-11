import 'package:elite_shop/common/Container/rounded_container.dart';
import 'package:elite_shop/common/product_card.dart';
import 'package:elite_shop/common/text/product_price_text.dart';
import 'package:elite_shop/common/text/product_title_text.dart';
import 'package:elite_shop/utils/enum.dart';
import 'package:elite_shop/utils/sizes.dart';
import 'package:flutter/material.dart';

class EProductMetaData extends StatelessWidget {
  final String? productName;
  final String? productPrice;
  final String? originalPrice;
  final String? discount;
  final String? brand;
  final String? stock;

  const EProductMetaData({
    super.key,
    this.productName = 'White Nike Sports Shoes',
    this.productPrice = '175',
    this.originalPrice = '250',
    this.discount = '25%',
    this.brand = 'Nike',
    this.stock = 'In Stock',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            ERoundedContainer(
              radius: ESizes.sm,
              backgroundColor: Colors.redAccent,
              padding: const EdgeInsets.symmetric(
                horizontal: ESizes.sm,
                vertical: ESizes.spaceBtwItems / 4,
              ),
              child: Text(
                discount ?? "25% ",
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium!.apply(color: Colors.black),
              ),
            ),

            const SizedBox(width: ESizes.spaceBtwItems / 2),

            Text(
              "\$${originalPrice ?? '250'}",
              style: Theme.of(context).textTheme.titleLarge!.apply(
                color: Colors.black,
                decoration: TextDecoration.lineThrough,
              ),
            ),
            const SizedBox(width: ESizes.spaceBtwItems / 2),

            EProductPriceText(price: productPrice ?? "175", isLarge: true),
          ],
        ),

        const SizedBox(height: ESizes.spaceBtwItems / 2),
        EProductTitleText(title: productName ?? "White Nike Sports Shoes"),
        const SizedBox(height: ESizes.spaceBtwItems / 2),

        Row(
          children: [
            EProductTitleText(title: "Status"),
            const SizedBox(width: ESizes.spaceBtwItems / 2),
            Text(
              stock ?? "In Stock",
              style: Theme.of(context).textTheme.bodyMedium!.apply(
                color: Colors.orange,
                fontWeightDelta: 2,
              ),
            ),
          ],
        ),

        Row(
          children: [
            const SizedBox(width: ESizes.spaceBtwItems / 2),
            EBrandTitleWithVerifiedIcon(
              title: brand ?? "Nike",
              brandTextSize: TextSizes.medium,
            ),
          ],
        ),
      ],
    );
  }
}
