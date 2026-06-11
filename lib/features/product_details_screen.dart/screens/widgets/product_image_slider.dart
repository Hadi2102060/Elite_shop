import 'package:elite_shop/common/banner/banner_image.dart';
import 'package:elite_shop/utils/sizes.dart';
import 'package:elite_shop/utils/demo_images.dart';
import 'package:flutter/material.dart';

class EProductImageSlider extends StatelessWidget {
  const EProductImageSlider({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          SizedBox(
            height: 500,
            child: Container(
              width: double.infinity,
              height: 300,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(demoImageUrl('EImages.product20')),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            bottom: 30,
            right: 0,
            left: ESizes.defaultSpace,

            child: SizedBox(
              height: 60,
              child: ListView.separated(
                separatorBuilder: (_, __) =>
                    const SizedBox(width: ESizes.spaceBtwItems),
                itemCount: 8,
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                physics: const AlwaysScrollableScrollPhysics(),
                itemBuilder: (_, index) {
                  return ERoundedBannerImage(
                    width: 60,
                    backgroundColor: Colors.white,
                    imageUrl: "EImages.product19",
                    borderRadius: ESizes.sm,
                    border: Border.all(color: Colors.black, width: 2),
                    padding: const EdgeInsets.all(ESizes.sm),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
