import 'package:elite_shop/common/text/section_heading.dart';
import 'package:elite_shop/features/product_details_screen.dart/screens/widgets/bottom_add_to_cart.dart';
import 'package:elite_shop/features/product_details_screen.dart/screens/widgets/product_data.dart';
import 'package:elite_shop/features/product_details_screen.dart/screens/widgets/product_image_slider.dart';
import 'package:elite_shop/features/product_details_screen.dart/screens/widgets/products_attributes.dart';
import 'package:elite_shop/features/product_details_screen.dart/screens/widgets/rating_share_widget.dart';
import 'package:elite_shop/features/product_details_screen.dart/screens/widgets/user_review_card.dart';
import 'package:elite_shop/utils/sizes.dart';
import 'package:flutter/material.dart';

import 'package:readmore/readmore.dart';

class ProductDetailScreen extends StatelessWidget {
  final Map<String, dynamic>? product;

  const ProductDetailScreen({super.key, this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: EBottomAddToCard(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            EProductImageSlider(),

            ERatingAndShare(),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  EProductMetaData(
                    productName: product?['name'],
                    productPrice: product?['price']?.toString(),
                    discount: product?['discount']?.toString(),
                    brand: product?['category'],
                  ),

                  EProductAttribute(),
                  SizedBox(height: ESizes.spaceBtwSections),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      child: const Text("CheckOut"),
                    ),
                  ),

                  SizedBox(height: ESizes.spaceBtwSections),

                  ESectionHeading(
                    title: "Description",
                    showActionButton: false,
                  ),
                  SizedBox(height: ESizes.spaceBtwItems),

                  ReadMoreText(
                    "This is a Product description for Blue Nike Sleeve less vest. There are more things that can be added but  i am just showing the basic structure of the product details screen. You can add more details as per your requirement.",
                    trimLines: 2,
                    trimMode: TrimMode.Line,
                    trimCollapsedText: "Read more",
                    trimExpandedText: "Show less",
                    moreStyle: TextStyle(
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                    ),
                    lessStyle: TextStyle(
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                    ),
                  ),

                  // Reviews
                  const Divider(),
                  const SizedBox(height: ESizes.spaceBtwItems),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ESectionHeading(
                        title: "Reviews(199)",
                        showActionButton: false,
                      ),
                      const SizedBox(height: ESizes.spaceBtwItems),
                      const UserReviewCard(),
                    ],
                  ),
                  const SizedBox(height: ESizes.spaceBtwSections),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
