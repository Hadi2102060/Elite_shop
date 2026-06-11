import 'package:elite_shop/common/Container/rounded_container.dart';
import 'package:elite_shop/common/rating/rating_bar_indicator.dart';
import 'package:elite_shop/utils/sizes.dart';
import 'package:flutter/material.dart';
import 'package:elite_shop/utils/demo_images.dart';
import 'package:readmore/readmore.dart';

class UserReviewCard extends StatelessWidget {
  const UserReviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(
                    demoImageUrl('EImages.user2', width: 128, height: 128),
                  ),
                ),
                const SizedBox(width: ESizes.spaceBtwItems),
                Text("Md Hadi", style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
            IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
          ],
        ),

        // Reviews
        Row(
          children: [
            ERatingBarIndicator(rating: 4),
            SizedBox(width: ESizes.spaceBtwItems),
            Text(
              "16 April 2026",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        SizedBox(height: ESizes.spaceBtwItems),
        ReadMoreText(
          "The user interface of the app is quite intuitive. I was able to navigate and make purchases seamlessly, Great job!",
          trimLength: 1,
          trimMode: TrimMode.Line,
          trimExpandedText: "show less",
          trimCollapsedText: "show more",
          moreStyle: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
          lessStyle: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),

        SizedBox(height: ESizes.spaceBtwItems),

        // Company Reviews
        ERoundedContainer(
          backgroundColor: Colors.grey.shade100,
          child: Padding(
            padding: const EdgeInsets.all(ESizes.md),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "E's Store",
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      "02 nov, 2026",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
                SizedBox(height: ESizes.spaceBtwItems),
                ReadMoreText(
                  "The user interface of the app is quite intuitive. I was able to navigate and make purchases seamlessly, Great job!",
                  trimLength: 1,
                  trimMode: TrimMode.Line,
                  trimExpandedText: "show less",
                  trimCollapsedText: "show more",
                  moreStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                  lessStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: ESizes.spaceBtwSections),
      ],
    );
  }
}
