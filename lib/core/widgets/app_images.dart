import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'app_loading.dart';
class FallbackImageSearcher {
  // Common fallback image URLs for hotels
  static List<String> hotelFallbackUrls = [
    'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=400',
    'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=400',
    'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?w=400',
    'https://images.pexels.com/photos/258154/pexels-photo-258154.jpeg?w=400',
    'https://images.pexels.com/photos/271624/pexels-photo-271624.jpeg?w=400',
  ];

  // Restaurant fallback URLs
  static List<String> restaurantFallbackUrls = [
    'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=400',
    'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=400',
    'https://images.unsplash.com/photo-1511690656952-34342bb7c2f2?w=400',
  ];

  // Generic placeholder URLs
  static List<String> genericFallbackUrls = [
    'https://via.placeholder.com/400x300/E5E5E5/9E9E9E?text=Image',
    'https://picsum.photos/400/300?grayscale',
    'https://dummyimage.com/400x300/cccccc/969696.jpg&text=No+Image',
  ];

  // Search for appropriate fallback based on context
  static List<String> getFallbackUrls(String? context) {
    switch (context?.toLowerCase()) {
      case 'hotel':
      case 'hotels':
      case 'accommodation':
        return hotelFallbackUrls;
      case 'restaurant':
      case 'dining':
      case 'food':
        return restaurantFallbackUrls;
      default:
        return genericFallbackUrls;
    }
  }

  // Create fallback URL based on image name/description
  static String generateFallbackUrl(String? imageName, {int width = 400, int height = 300}) {
    final cleanName = imageName?.replaceAll(' ', '+') ?? 'placeholder';
    return 'https://via.placeholder.com/${width}x$height/E5E5E5/9E9E9E?text=$cleanName';
  }
}

enum ImageType { network, asset, svg }

class AppImage extends StatelessWidget {
  final String? path;
  final ImageType imageType;
  final Color? color;
  final double? height;
  final double? width;
  final BoxFit? fit;
  final String? fallbackNetworkUrl; // Network fallback instead of asset
  final List<String>? fallbackSearchUrls; // Multiple fallback options

  const AppImage._({
    required this.path,
    required this.imageType,
    this.color,
    this.height,
    this.width,
    this.fit,
    this.fallbackNetworkUrl,
    this.fallbackSearchUrls,
  });

  factory AppImage.network(
    String? url, {
    String? fallbackNetworkUrl,
    List<String>? fallbackSearchUrls,
    Color? color,
    double? height,
    double? width,
    BoxFit? fit,
  }) {
    return AppImage._(
      path: url,
      imageType: ImageType.network,
      color: color,
      height: height,
      width: width,
      fit: fit ?? BoxFit.cover,
      fallbackNetworkUrl: fallbackNetworkUrl,
      fallbackSearchUrls: fallbackSearchUrls,
    );
  }

  factory AppImage.asset(
    String assetPath, {
    Color? color,
    double? height,
    double? width,
    BoxFit? fit,
  }) {
    return AppImage._(
      path: assetPath,
      imageType: ImageType.asset,
      color: color,
      height: height,
      width: width,
      fit: fit ?? BoxFit.cover,
    );
  }

  factory AppImage.svg(
    String svgPath, {
    Color? color,
    double? height,
    double? width,
    BoxFit? fit,
  }) {
    return AppImage._(
      path: svgPath,
      imageType: ImageType.svg,
      color: color,
      height: height ?? 24.h,
      width: width ?? 24.w,
      fit: fit ?? BoxFit.none,
    );
  }

  @override
  Widget build(BuildContext context) {
    switch (imageType) {
      case ImageType.network:
        return _buildNetworkImage();

      case ImageType.asset:
        if (path == null || path!.isEmpty) {
          return _buildDefaultFallback();
        }
        
        try {
          return Image.asset(
            path!,
            color: color,
            height: height,
            width: width,
            fit: fit ?? BoxFit.cover,
          );
        } catch (e) {
          return _buildDefaultFallback();
        }

      case ImageType.svg:
        if (path == null || path!.isEmpty) {
          return _buildDefaultFallback();
        }
        
        try {
          return SizedBox(
            height: height,
            width: width,
            child: FittedBox(
              fit: fit ?? BoxFit.contain,
              child: SvgPicture.asset(
                path!,
                colorFilter: color != null
                    ? ColorFilter.mode(color!, BlendMode.srcIn)
                    : null,
              ),
            ),
          );
        } catch (e) {
          return _buildDefaultFallback();
        }

      default:
        return _buildDefaultFallback();
    }
  }

  Widget _buildNetworkImage() {
    if (path == null || path!.isEmpty) {
      return _buildFallbackChain();
    }

    if (path!.endsWith(".svg")) {
      return SvgPicture.network(
        path!,
        colorFilter: color != null
            ? ColorFilter.mode(color!, BlendMode.srcIn)
            : null,
        height: height,
        width: width,
        fit: fit ?? BoxFit.contain,
        placeholderBuilder: (context) => AppLoading.circularProgressIndicator(),
      );
    } else {
      return Image.network(
        path!,
        color: color,
        height: height,
        width: width,
        fit: fit ?? BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return SizedBox(
            height: height,
            width: width,
            child: Center(
              child: AppLoading.circularProgressIndicator(),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return _buildFallbackChain();
        },
      );
    }
  }

  Widget _buildFallbackChain() {
    // Try single fallback URL first
    if (fallbackNetworkUrl != null && fallbackNetworkUrl!.isNotEmpty) {
      return _buildFallbackNetworkImage(fallbackNetworkUrl!);
    }

    // Try search URLs if available
    if (fallbackSearchUrls != null && fallbackSearchUrls!.isNotEmpty) {
      return _buildSearchFallbackImages();
    }

    // Final fallback - default icon
    return _buildDefaultFallback();
  }

  Widget _buildFallbackNetworkImage(String fallbackUrl) {
    return Image.network(
      fallbackUrl,
      color: color,
      height: height,
      width: width,
      fit: fit ?? BoxFit.cover,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return SizedBox(
          height: height,
          width: width,
          child: Center(
            child: AppLoading.circularProgressIndicator(),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        // If single fallback fails, try search URLs
        if (fallbackSearchUrls != null && fallbackSearchUrls!.isNotEmpty) {
          return _buildSearchFallbackImages();
        }
        return _buildDefaultFallback();
      },
    );
  }

  Widget _buildSearchFallbackImages() {
    return FutureBuilder<String?>(
      future: _findWorkingImageUrl(fallbackSearchUrls!),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return SizedBox(
            height: height,
            width: width,
            child: Center(
              child: AppLoading.circularProgressIndicator(),
            ),
          );
        }

        if (snapshot.hasData && snapshot.data != null) {
          return Image.network(
            snapshot.data!,
            color: color,
            height: height,
            width: width,
            fit: fit ?? BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return _buildDefaultFallback();
            },
          );
        }

        return _buildDefaultFallback();
      },
    );
  }

  Future<String?> _findWorkingImageUrl(List<String> urls) async {
    for (String url in urls) {
      try {
        final response = await NetworkAssetBundle(Uri.parse(url)).load('');
        if (response.lengthInBytes > 0) {
          return url;
        }
      } catch (e) {
        continue; // Try next URL
      }
    }
    return null; // No working URL found
  }

  Widget _buildDefaultFallback() {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(
        Icons.image_not_supported,
        size: (height != null && width != null) 
            ? (height! < width! ? height! * 0.5 : width! * 0.5)
            : 24,
        color: Colors.grey.shade400,
      ),
    );
  }
}
