import 'package:elite_shop/common/Container/rounded_container.dart';
import 'package:elite_shop/common/choice_color/circular_color.dart';
import 'package:elite_shop/common/text/product_price_text.dart';
import 'package:elite_shop/common/text/product_title_text.dart';
import 'package:elite_shop/common/text/section_heading.dart';
import 'package:elite_shop/utils/sizes.dart';
import 'package:flutter/material.dart';

class EProductAttribute extends StatefulWidget {
  const EProductAttribute({super.key});

  @override
  State<EProductAttribute> createState() => _EProductAttributeState();
}

class _EProductAttributeState extends State<EProductAttribute> {
  int selectedColorIndex = 0;
  int selectedSizeIndex = 0;

  final List<Color> availableColors = [
    Colors.green,
    Colors.blue,
    Colors.purple,
  ];
  final List<String> availableSizes = ['EU 34', 'EU 35', 'EU 36', 'EU 38'];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ERoundedContainer(
          padding: const EdgeInsets.all(ESizes.md),
          backgroundColor: Colors.grey.shade100,
          child: Column(
            children: [
              Row(
                children: [
                  ESectionHeading(title: "Variation", showActionButton: false),
                  SizedBox(width: ESizes.spaceBtwItems),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          EProductTitleText(title: "Price : ", smallSize: true),
                          SizedBox(width: ESizes.spaceBtwItems),

                          Text(
                            "\$100",
                            style: Theme.of(context).textTheme.bodyMedium!
                                .apply(decoration: TextDecoration.lineThrough),
                          ),
                          SizedBox(width: ESizes.spaceBtwItems),
                          EProductPriceText(price: "20"),
                        ],
                      ),

                      Row(
                        children: [
                          EProductTitleText(title: "Stock : ", smallSize: true),
                          SizedBox(width: ESizes.spaceBtwItems),
                          Text(
                            "In Stock",
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),

              EProductTitleText(
                title:
                    "This is the Description of the Product and it can go upto max 4 lines.",
                smallSize: true,
                maxLines: 4,
              ),
            ],
          ),
        ),

        SizedBox(height: ESizes.spaceBtwSections),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ESectionHeading(title: "Colors", showActionButton: false),
            SizedBox(height: ESizes.spaceBtwItems),
            Wrap(
              spacing: 12,
              children: List.generate(availableColors.length, (i) {
                return ECircularColor(
                  color: availableColors[i],
                  selected: selectedColorIndex == i,
                  onTap: () {
                    setState(() => selectedColorIndex = i);
                  },
                );
              }),
            ),
          ],
        ),

        SizedBox(height: ESizes.spaceBtwItems),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ESectionHeading(title: "Sizes", showActionButton: false),
            SizedBox(height: ESizes.spaceBtwItems),
            Wrap(
              spacing: 12,
              children: List.generate(availableSizes.length, (i) {
                final selected = selectedSizeIndex == i;
                return GestureDetector(
                  onTap: () => setState(() => selectedSizeIndex = i),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: selected
                              ? Theme.of(context).primaryColor
                              : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: selected
                                ? Theme.of(context).primaryColor
                                : Colors.grey.shade300,
                            width: selected ? 2 : 1,
                          ),
                          boxShadow: [
                            if (!selected)
                              BoxShadow(
                                color: Colors.black.withOpacity(0.03),
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                          ],
                        ),
                        child: Text(
                          availableSizes[i],
                          style: Theme.of(context).textTheme.bodyMedium!
                              .copyWith(
                                color: selected ? Colors.white : Colors.black,
                                fontWeight: selected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                              ),
                        ),
                      ),

                      if (selected)
                        Positioned(
                          top: -8,
                          right: -8,
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: Theme.of(context).primaryColor,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.15),
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.check,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              }),
            ),
          ],
        ),
      ],
    );
  }
}
