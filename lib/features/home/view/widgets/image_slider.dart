import 'dart:async';
import 'dart:math';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/networking/models/home_models.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/app_images.dart';
 
class ApiImageSlider extends StatefulWidget {
  final List<AdRecord> adsData;
  final Function(String?) onAdTap;

  const ApiImageSlider({
    super.key,
    required this.adsData,
    required this.onAdTap,
  });

  @override
  State<ApiImageSlider> createState() => _ApiImageSliderState();
}

class _ApiImageSliderState extends State<ApiImageSlider> with TickerProviderStateMixin {
  final PageController _pageController = PageController(viewportFraction: 0.9);
  int _currentPage = 0;
  Timer? _autoScrollTimer;
  late AnimationController _fadeController;
  late AnimationController _scaleController;
  bool _isUserInteracting = false;
  final double _imageWidth = 375.w;
  final double _imageHeight = 142.h;
  final double _imageSpacing = 8;
  bool _autoPlayedOnce = false;
  
  final List<String> _fallbackImages = [
    'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=800&q=80',
    'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=800&q=80',
    'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=800&q=80',
  ];

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startAutoScroll();
    });
    
    // Debug: Print ads data
    print('🔍 ApiImageSlider - Ads Data Count: ${widget.adsData.length}');
    for (int i = 0; i < widget.adsData.length; i++) {
      print('🔍 Ad $i: ID=${widget.adsData[i].id}, Image=${widget.adsData[i].image}, Active=${widget.adsData[i].isActive}');
    }
  }

  void _startAutoScroll() {
    final images = widget.adsData.isNotEmpty 
        ? widget.adsData 
        : _getFallbackImages();
    _autoScrollTimer?.cancel();
    if (images.isNotEmpty && !_autoPlayedOnce) {
      _autoScrollTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
        if (!_isUserInteracting && _pageController.hasClients) {
          if (_currentPage < images.length - 1) {
            _currentPage++;
            _pageController.animateToPage(
              _currentPage,
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeInOut,
            );
          } else {
            // Stop auto play at the last image, do not loop
            _autoPlayedOnce = true;
            _autoScrollTimer?.cancel();
          }
        }
      });
    }
  }

  void _animateToPage(int page) {
    _pageController.animateToPage(
      page,
      duration: const Duration(milliseconds: 1200),
      curve: Curves.easeInOutCubic,
    );
  }

  void _onUserInteraction() {
    _isUserInteracting = true;
    _autoScrollTimer?.cancel();
    
    // Resume auto-scroll after 8 seconds of no interaction
    Timer(const Duration(seconds: 8), () {
      if (mounted) {
        _isUserInteracting = false;
        _startAutoScroll();
      }
    });
  }

  List<AdRecord> _getFallbackImages() {
    return List.generate(3, (index) => AdRecord(
      id: index,
      image: "https://images.pexels.com/photos/32590595/pexels-photo-32590595.jpeg",
      isActive: 1,
    ));
  }

  String? _validateImageUrl(String? url) {
    if (url == null || url.isEmpty) {
      print('❌ Invalid image URL: null or empty');
      return null;
    }
    
    // Check if URL is valid
    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      print('❌ Invalid image URL format: $url');
      return null;
    }
    
    print('✅ Valid image URL: $url');
    return url;
  }

  @override
  void dispose() {
    _pageController.dispose();
    _autoScrollTimer?.cancel();
    _fadeController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final images = widget.adsData.isNotEmpty 
        ? widget.adsData 
        : _getFallbackImages();
    final double screenWidth = MediaQuery.of(context).size.width;

    return SizedBox(
      height: _imageHeight,
      width: screenWidth,
      child: PageView.builder(
        controller: _pageController,
        itemCount: images.length,
        padEnds: false,
        physics: const BouncingScrollPhysics(),
        onPageChanged: (int index) {
          setState(() {
            _currentPage = index;
          });
          _fadeController.forward().then((_) => _fadeController.reverse());
          _scaleController.forward().then((_) => _scaleController.reverse());
        },
        itemBuilder: (context, index) {
          final ad = images[index];
          final isActive = index == _currentPage;
          return Padding(
            padding: EdgeInsets.only(
              left: index == 0 ? 8 : 0,
              right: _imageSpacing,
            ),
            child: _buildImageCard(ad, isActive, screenWidth),
          );
        },
      ),
    );
  }

  Widget _buildImageCard(AdRecord ad, bool isActive, double width) {
    return InkWell(
      onTap: () {
        widget.onAdTap(ad.link);
      },
      child: AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
      width: width,
      padding: EdgeInsets.only(bottom: 1.h),     
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: ad.image != null && ad.image!.isNotEmpty
            ? Image.network(
                ad.image!,
                width: width,
                height: _imageHeight,
                // عرض الصورة كما هي من الباك إند
                fit: BoxFit.cover,
                filterQuality: FilterQuality.high,
                cacheWidth: (width * 2).toInt(),
                cacheHeight: (_imageHeight * 2).toInt(),
                errorBuilder: (context, error, stackTrace) {
                  print('❌ Image Error for ad ${ad.id}: $error');
                  final fallback = _fallbackImages[Random().nextInt(_fallbackImages.length)];
                  return Image.network(
                    fallback,
                    width: width,
                    height: _imageHeight,
                    fit: BoxFit.contain,
                    filterQuality: FilterQuality.high,
                    cacheWidth: (width * 2).toInt(),
                    cacheHeight: (_imageHeight * 2).toInt(),
                  );
                },
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    width: width,
                    height: _imageHeight,
                    decoration: BoxDecoration(
                      color: AppColors.greyTextColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(
                            color: AppColors.goldColor,
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                    loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                          SizedBox(height: 8.h),
                          Text(
                          'loading'.tr,
                            style: AppTextStyle.styleSize12Weight400.copyWith(
                              color: AppColors.greyTextColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              )
            : Image.network(
                _fallbackImages[Random().nextInt(_fallbackImages.length)],
                width: width,
                height: _imageHeight,
                fit: BoxFit.contain,
                filterQuality: FilterQuality.high,
                cacheWidth: (width * 2).toInt(),
                cacheHeight: (_imageHeight * 2).toInt(),
              ),
      ),
    ));
  }
}
