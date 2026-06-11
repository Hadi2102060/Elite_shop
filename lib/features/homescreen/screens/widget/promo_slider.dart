import 'package:carousel_slider/carousel_slider.dart';
import 'package:elite_shop/common/banner/banner_image.dart';
import 'package:elite_shop/utils/sizes.dart';
import 'package:flutter/material.dart';

class EPromoSlider extends StatelessWidget {
  const EPromoSlider({super.key, required this.banners});

  final List<String> banners;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          items: banners.map((bannerUrl) {
            return SizedBox(
              width: double.infinity,
              height: ESizes.imageCarouselHeight,
              child: ERoundedBannerImage(
                imageUrl: bannerUrl,
                borderRadius: ESizes.borderRadiusLg,
                height: ESizes.imageCarouselHeight,
                fit: BoxFit.cover,
              ),
            );
          }).toList(),

          options: CarouselOptions(
            viewportFraction: 1,
            height: ESizes.imageCarouselHeight,
            onPageChanged: (index, _) {},
            enableInfiniteScroll: true,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 4),
            enlargeCenterPage: false,
          ),
        ),

        const SizedBox(height: ESizes.spaceBtwSections),
      ],
    );
  }
}
