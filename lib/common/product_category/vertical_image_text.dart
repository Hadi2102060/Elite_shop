import 'package:elite_shop/utils/sizes.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:elite_shop/utils/demo_images.dart';

class EVerticalImageText extends StatelessWidget {
  const EVerticalImageText({
    super.key,
    required this.image,
    required this.title,
    required this.textColor,
    this.backgroundColor = Colors.white,
    this.onTap,
  });

  final String image, title;
  final Color textColor;
  final Color? backgroundColor;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(right: ESizes.spaceBtwItems),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 56,
              height: 56,
              padding: const EdgeInsets.all(ESizes.xs),
              decoration: BoxDecoration(
                color:
                    backgroundColor ??
                    Theme.of(context).scaffoldBackgroundColor,
                shape: BoxShape.circle,
              ),
              child: ClipOval(child: SizedBox.expand(child: _buildImage())),
            ),
            const SizedBox(height: ESizes.spaceBtwItems / 2),
            SizedBox(
              width: 55,
              child: Text(
                title,
                style: Theme.of(
                  context,
                ).textTheme.labelMedium!.apply(color: textColor),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage() {
    // Detect demo images (EImages.*), absolute network URLs, server-relative paths,
    // and simple filenames returned by API (e.g. "product_12.png").
    final isDemo = image.startsWith('EImages.');
    final hasImageExt = RegExp(
      r"\.(png|jpe?g|webp)",
      caseSensitive: false,
    ).hasMatch(image);
    final isAssetPath = image.startsWith('assets/');
    final isAbsoluteUrl = image.startsWith('http') || image.startsWith('//');
    final isServerRelative = image.startsWith('/');
    final containsHost = image.contains('hadi.olivosoft.com');

    final isNetwork =
        isAbsoluteUrl ||
        isServerRelative ||
        containsHost ||
        (hasImageExt && !isAssetPath && !isDemo);

    if (isDemo) {
      final String imageUrl = demoImageUrl(image, width: 120, height: 120);
      return CachedNetworkImage(
        imageUrl: imageUrl,
        cacheKey: image,
        memCacheWidth: 120,
        memCacheHeight: 120,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        placeholder: (context, url) => Container(
          color: Colors.grey[100],
          child: const Center(
            child: SizedBox(
              height: 16,
              width: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.grey,
              ),
            ),
          ),
        ),
        errorWidget: (context, url, error) => Container(
          color: Colors.grey[100],
          child: const Center(
            child: Icon(
              Icons.image_not_supported,
              size: 18,
              color: Colors.grey,
            ),
          ),
        ),
      );
    }

    if (isNetwork) {
      String imageUrl = image;
      if (imageUrl.startsWith('//')) {
        imageUrl = 'https:$imageUrl';
      } else if (imageUrl.startsWith('/'))
        imageUrl = 'https://hadi.olivosoft.com$imageUrl';
      else if (!imageUrl.startsWith('http') && hasImageExt) {
        imageUrl = 'https://hadi.olivosoft.com/images/$imageUrl';
      }

      return CachedNetworkImage(
        imageUrl: imageUrl,
        memCacheWidth: 120,
        memCacheHeight: 120,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        placeholder: (context, url) => Container(
          color: Colors.grey[100],
          child: const Center(
            child: SizedBox(
              height: 18,
              width: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.grey,
              ),
            ),
          ),
        ),
        errorWidget: (context, url, error) => Container(
          color: Colors.grey[100],
          child: const Center(
            child: Icon(
              Icons.image_not_supported,
              size: 18,
              color: Colors.grey,
            ),
          ),
        ),
      );
    }

    return Image.asset(
      image,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      cacheWidth: 120,
      cacheHeight: 120,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: Colors.grey[100],
          child: const Center(
            child: Icon(
              Icons.image_not_supported,
              size: 18,
              color: Colors.grey,
            ),
          ),
        );
      },
    );
  }
}
