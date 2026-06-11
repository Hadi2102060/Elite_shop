import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:elite_shop/utils/demo_images.dart';

class ERoundedBannerImage extends StatelessWidget {
  const ERoundedBannerImage({
    super.key,
    this.width,
    this.height,
    required this.imageUrl,
    this.applyImageRadius = true,
    this.border,
    this.backgroundColor = Colors.transparent,
    this.fit = BoxFit.cover,
    this.padding,
    this.isNetworkImage = false,
    this.onPressed,
    this.borderRadius = 12.0,
  });

  final double? width, height;
  final String imageUrl;
  final bool applyImageRadius;
  final BoxBorder? border;
  final Color backgroundColor;
  final BoxFit? fit;
  final EdgeInsetsGeometry? padding;
  final bool isNetworkImage;
  final VoidCallback? onPressed;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: width,
        height: height,
        padding: padding,
        decoration: BoxDecoration(
          border: border,
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: ClipRRect(
          borderRadius: applyImageRadius
              ? BorderRadius.circular(borderRadius)
              : BorderRadius.zero,
          child: _buildImage(),
        ),
      ),
    );
  }

  Widget _buildImage() {
    final isNetworkUrl =
        imageUrl.startsWith('http://') || imageUrl.startsWith('https://');

    if (isNetworkUrl) {
      return _OptimizedNetworkImage(imageUrl: imageUrl, fit: fit);
    }

    if (imageUrl.startsWith('EImages.')) {
      return Image.network(
        demoImageUrl(imageUrl),
        fit: fit,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: Colors.grey[300],
            child: Center(
              child: Icon(
                Icons.image_not_supported_outlined,
                color: Colors.grey[600],
              ),
            ),
          );
        },
      );
    }

    return Image.asset(
      imageUrl,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: Colors.grey[300],
          child: Center(
            child: Icon(
              Icons.image_not_supported_outlined,
              color: Colors.grey[600],
            ),
          ),
        );
      },
    );
  }
}

class _OptimizedNetworkImage extends StatefulWidget {
  final String imageUrl;
  final BoxFit? fit;

  const _OptimizedNetworkImage({required this.imageUrl, this.fit});

  @override
  State<_OptimizedNetworkImage> createState() => _OptimizedNetworkImageState();
}

class _OptimizedNetworkImageState extends State<_OptimizedNetworkImage> {
  late String _currentUrl;
  late List<String> _urlsToTry;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _setupUrls();
  }

  void _setupUrls() {
    _currentUrl = widget.imageUrl;
    _urlsToTry = [widget.imageUrl];

    // Add fallback extension
    if (widget.imageUrl.endsWith('.png')) {
      _urlsToTry.add(widget.imageUrl.replaceAll('.png', '.jpg'));
    } else if (widget.imageUrl.endsWith('.jpg') ||
        widget.imageUrl.endsWith('.jpeg')) {
      _urlsToTry.add(
        widget.imageUrl.replaceAll(RegExp(r'\.(jpg|jpeg)$'), '.png'),
      );
    }

    _currentIndex = 0;
  }

  void _switchToNextUrl() {
    if (mounted && _currentIndex < _urlsToTry.length - 1) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          setState(() {
            _currentIndex++;
            _currentUrl = _urlsToTry[_currentIndex];
          });
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_currentIndex >= _urlsToTry.length) {
      return _buildErrorWidget();
    }

    return CachedNetworkImage(
      imageUrl: _currentUrl,
      fit: widget.fit ?? BoxFit.cover,
      cacheManager: CacheManager(
        Config(
          'elite_shop_cache',
          stalePeriod: const Duration(days: 7),
          maxNrOfCacheObjects: 200,
        ),
      ),
      httpHeaders: const {'Connection': 'keep-alive', 'Accept': 'image/*'},
      placeholder: (context, url) {
        return Container(
          color: Colors.grey[200],
          child: const Center(
            child: SizedBox(
              width: 30,
              height: 30,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.grey),
              ),
            ),
          ),
        );
      },
      errorWidget: (context, url, error) {
        _switchToNextUrl();
        return _buildErrorWidget();
      },
    );
  }

  Widget _buildErrorWidget() {
    return Container(
      color: Colors.grey[300],
      child: Center(
        child: Icon(
          Icons.image_not_supported_outlined,
          color: Colors.grey[600],
          size: 40,
        ),
      ),
    );
  }
}
