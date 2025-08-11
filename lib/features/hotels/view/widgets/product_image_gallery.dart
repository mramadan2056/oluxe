import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/constants/app_colors.dart';
import 'package:oluxe/core/styles/text_styles.dart';
import 'package:oluxe/core/widgets/app_images.dart';

class ProductImageGallery extends StatefulWidget {
  final List<String> images;
  final bool hasOffer;
  final String? offerText;

  const ProductImageGallery({
    super.key,
    required this.images,
    this.hasOffer = false,
    this.offerText,
  });

  @override
  State<ProductImageGallery> createState() => _ProductImageGalleryState();
}

class _ProductImageGalleryState extends State<ProductImageGallery> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final validImages = widget.images.where((img) => img.isNotEmpty).toList();
    
    if (validImages.isEmpty) {
      return _buildFallbackImage();
    }

    return Stack(
      children: [
        // Main Image Carousel
        PageView.builder(
          controller: _pageController,
          itemCount: validImages.length,
          onPageChanged: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () => _openFullScreenGallery(index),
              child: AppImage.network(
                validImages[index],
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
                fallbackNetworkUrl: 'https://images.pexels.com/photos/258154/pexels-photo-258154.jpeg',
              ),
            );
          },
        ),

        // Offer Badge
        if (widget.hasOffer && widget.offerText != null)
          Positioned(
            top: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                widget.offerText!,
                style: AppTextStyle.styleSize12Weight700.copyWith(
                  color: Colors.white,
                ),
              ),
            ),
          ),

        // Page Indicators
        if (validImages.length > 1)
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                validImages.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _currentIndex == index ? 20 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentIndex == index 
                        ? AppColors.goldColor 
                        : Colors.white.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),

        // Image Counter
        if (validImages.length > 1)
          Positioned(
            top: 20,
            left: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${_currentIndex + 1}/${validImages.length}',
                style: AppTextStyle.styleSize12Weight700.copyWith(
                  color: Colors.white,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildFallbackImage() {
    return Container(
      color: AppColors.greyTextColor.withOpacity(0.1),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.image_not_supported,
              size: 64,
              color: AppColors.greyTextColor,
            ),
            const SizedBox(height: 16),
            Text(
              'no_image_available'.tr,
              style: AppTextStyle.styleSize16Weight400.copyWith(
                color: AppColors.greyTextColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openFullScreenGallery(int initialIndex) {
    // Navigate to full screen image gallery
    // Implementation depends on your full screen image viewer
    Get.to(() => FullScreenImageGallery(
      images: widget.images,
      initialIndex: initialIndex,
    ));
  }
}

// Placeholder for full screen gallery - implement based on your existing viewer
class FullScreenImageGallery extends StatelessWidget {
  final List<String> images;
  final int initialIndex;

  const FullScreenImageGallery({
    super.key,
    required this.images,
    required this.initialIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: PageView.builder(
        controller: PageController(initialPage: initialIndex),
        itemCount: images.length,
        itemBuilder: (context, index) {
          return Center(
            child: AppImage.network(
              images[index],
              fit: BoxFit.contain,
            ),
          );
        },
      ),
    );
  }
}
