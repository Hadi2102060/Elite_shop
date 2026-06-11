import 'package:elite_shop/common/Container/rounded_container.dart';
import 'package:elite_shop/common/icons/circular_icon.dart';
import 'package:elite_shop/common/text/product_price_text.dart';
import 'package:elite_shop/common/text/product_title_text.dart';
import 'package:elite_shop/features/product_details_screen.dart/screens/product_details_screen.dart';
import 'package:elite_shop/utils/enum.dart';
import 'package:elite_shop/utils/sizes.dart';
import 'package:flutter/material.dart';
import 'package:elite_shop/common/banner/banner_image.dart';
import 'package:iconsax/iconsax.dart';

class EProductCardVertical extends StatelessWidget {
  final String productName;
  final String productPrice;
  final String? imageUrl;
  final String? discount;
  final String? brand;

  const EProductCardVertical({
    super.key,
    required this.productName,
    required this.productPrice,
    this.imageUrl,
    this.discount,
    this.brand,
  });

  @override
  Widget build(BuildContext context) {
    String? finalImageUrl = _sanitizeImageUrl(imageUrl);

    final productData = {
      'name': productName,
      'price': productPrice,
      'image': imageUrl,
      'discount': discount,
      'category': brand,
    };

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailScreen(product: productData),
          ),
        );
      },
      child: Container(
        width: 180,
        height: 280,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
          borderRadius: BorderRadius.circular(ESizes.productImageRadius),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildImageSection(finalImageUrl, context),

            _buildProductDetails(context),
          ],
        ),
      ),
    );
  }

  String? _sanitizeImageUrl(String? imageUrl) {
    if (imageUrl == null || imageUrl.isEmpty) return null;

    String url = imageUrl.replaceAll('\\/', '/').trim();

    if (!url.startsWith('http')) {
      if (url.startsWith('//')) {
        url = 'https:$url';
      } else if (url.startsWith('/')) {
        url = 'https://hadi.olivosoft.com$url';
      } else if (!url.startsWith('http')) {
        url = 'https://hadi.olivosoft.com/images/$url';
      }
    }

    return url;
  }

  Widget _buildImageSection(String? finalImageUrl, BuildContext context) {
    return ERoundedContainer(
      height: 160,
      width: double.infinity,
      padding: const EdgeInsets.all(ESizes.sm),
      backgroundColor: Colors.white,
      child: Stack(
        children: [
          Container(
            height: 160,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey[100],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: finalImageUrl != null
                  ? ERoundedBannerImage(
                      width: double.infinity,
                      height: 160,
                      imageUrl: finalImageUrl,
                      fit: BoxFit.cover,
                    )
                  : _buildNoImage(),
            ),
          ),

          if (_hasValidDiscount())
            Positioned(top: 8, left: 8, child: _buildDiscountTag(context)),

          Positioned(
            top: 8,
            right: 8,
            child: ECircularIcon(icon: Iconsax.heart5, color: Colors.red),
          ),
        ],
      ),
    );
  }

  Widget _buildNoImage() {
    return Container(
      color: Colors.grey[100],
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.image_not_supported, size: 40, color: Colors.grey[400]),
          const SizedBox(height: 4),
          Text(
            'No Image',
            style: TextStyle(fontSize: 10, color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }

  Widget _buildDiscountTag(BuildContext context) {
    return ERoundedContainer(
      radius: ESizes.sm,
      backgroundColor: Colors.red,
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      child: Text(
        '$discount% OFF',
        style: Theme.of(
          context,
        ).textTheme.labelSmall!.apply(color: Colors.white, fontWeightDelta: 1),
      ),
    );
  }

  bool _hasValidDiscount() {
    return discount != null &&
        discount != "0" &&
        discount != "null" &&
        discount!.isNotEmpty &&
        int.tryParse(discount!) != null &&
        int.parse(discount!) > 0;
  }

  Widget _buildProductDetails(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            EProductTitleText(title: productName, smallSize: true, maxLines: 2),

            const SizedBox(height: 4),

            _buildBrandSection(),

            const Spacer(),

            _buildPriceAndAddButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildBrandSection() {
    if (brand != null && brand!.isNotEmpty && brand != "null") {
      return EBrandTitleWithVerifiedIcon(
        title: brand!,
        brandTextSize: TextSizes.small,
      );
    } else {
      return const SizedBox(height: 20);
    }
  }

  Widget _buildPriceAndAddButton() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: EProductPriceText(price: productPrice, isLarge: false)),
        _buildAddButton(),
      ],
    );
  }

  Widget _buildAddButton() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(ESizes.cardRadiusMd),
          bottomRight: Radius.circular(ESizes.productImageRadius),
        ),
      ),
      child: const SizedBox(
        width: 36,
        height: 36,
        child: Center(child: Icon(Iconsax.add, color: Colors.white, size: 18)),
      ),
    );
  }
}

class EBrandTitleWithVerifiedIcon extends StatelessWidget {
  const EBrandTitleWithVerifiedIcon({
    super.key,
    required this.title,
    this.maxLines = 1,
    this.color,
    this.textAlign,
    this.brandTextSize = TextSizes.small,
  });

  final String title;
  final int maxLines;
  final Color? color;
  final TextAlign? textAlign;
  final TextSizes brandTextSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: EBrandTitleText(
            title: title,
            maxLines: maxLines,
            color: color,
            textAlign: textAlign,
            brandTextSize: brandTextSize,
          ),
        ),
        const SizedBox(width: 4),
        Icon(Iconsax.verify5, color: Colors.blue, size: 14),
      ],
    );
  }
}

class EBrandTitleText extends StatelessWidget {
  const EBrandTitleText({
    super.key,
    required this.title,
    this.maxLines = 1,
    this.color,
    this.textAlign,
    this.brandTextSize = TextSizes.small,
  });

  final String title;
  final int maxLines;
  final Color? color;
  final TextAlign? textAlign;
  final TextSizes brandTextSize;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      textAlign: textAlign,
      style: brandTextSize == TextSizes.small
          ? Theme.of(context).textTheme.labelMedium?.apply(color: color)
          : Theme.of(context).textTheme.bodyMedium?.apply(color: color),
    );
  }
}
