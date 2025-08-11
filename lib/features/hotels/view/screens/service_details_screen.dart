import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'dart:async';
import 'package:oluxe/core/networking/models/service_product_model.dart';
import 'package:oluxe/core/networking/models/time_slot_models.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_images.dart';
import 'package:oluxe/core/widgets/price_display_widget.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';
import '../../controllers/product_details_controller.dart';
import 'dart:ui';

/// Professional Product Details Screen with Modern Image Slider
class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProductDetailsController());

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8F9),
      body: _buildBody(controller),
    );
  }

  /// Builds the main body content
  Widget _buildBody(ProductDetailsController controller) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                _ModernImageSlider(product: controller.product),
                _ProductDetailsContent(controller: controller),
              ],
            ),
          ),
        ),
        _ProductBottomSection(controller: controller),
      ],
    );
  }
}

/// Modern Image Slider with Professional Animations and Status Bar
class _ModernImageSlider extends StatefulWidget {
  final ProductModel product;

  const _ModernImageSlider({required this.product});

  @override
  State<_ModernImageSlider> createState() => _ModernImageSliderState();
}

class _ModernImageSliderState extends State<_ModernImageSlider>
    with TickerProviderStateMixin {
  late PageController _pageController;
  late AnimationController _animationController;
  late AnimationController _dotsAnimationController;
  late AnimationController _parallaxController;
  late AnimationController _scaleController;
  
  final currentPage = 0.obs;
  final isAutoPlaying = true.obs;
  final isZooming = false.obs;
  Timer? _autoPlayTimer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    
    // Enhanced Animation controllers for 2030 smooth transitions
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    
    _dotsAnimationController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    _parallaxController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _startAutoPlay();
    _animationController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _animationController.dispose();
    _dotsAnimationController.dispose();
    _parallaxController.dispose();
    _scaleController.dispose();
    _autoPlayTimer?.cancel();
    super.dispose();
  }

  /// Start auto-play functionality with enhanced timing
  void _startAutoPlay() {
    final images = _getProductImages();
    if (images.length > 1) {
      _autoPlayTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
        if (isAutoPlaying.value && _pageController.hasClients && !isZooming.value) {
          final nextPage = (currentPage.value + 1) % images.length;
          _pageController.animateToPage(
            nextPage,
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeInOutCubic,
          );
        }
      });
    }
  }

  /// Stop auto-play when user interacts
  void _stopAutoPlay() {
    isAutoPlaying.value = false;
    _autoPlayTimer?.cancel();
    
    // Resume auto-play after 4 seconds
    Timer(const Duration(seconds: 4), () {
      if (mounted && !isZooming.value) {
        isAutoPlaying.value = true;
        _startAutoPlay();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final images = _getProductImages();

    return Container(
      width: 375.w,
      height: 306.h,
      child: Stack(
        children: [
          _buildImagePageView(images),
          _buildBackButton(),
          _buildDotsIndicator(images),
          _buildImageCounter(images),
        ],
      ),
    );
  }

  /// Gets product images with fallback
  List<String> _getProductImages() {
    final images = <String>[];
    
    if (widget.product.images?.isNotEmpty == true) {
      images.addAll(widget.product.images!.where((img) => img.isNotEmpty));
    }
    
    if (images.isEmpty && widget.product.mainImage?.isNotEmpty == true) {
      images.add(widget.product.mainImage!);
    }
    
 
    
    return images;
  }

  /// Build the main image PageView with enhanced animations
  Widget _buildImagePageView(List<String> images) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.scale(
          scale: 0.98 + (0.02 * _animationController.value),
          child: PageView.builder(
            controller: _pageController,
            itemCount: images.length,
            onPageChanged: (index) {
              currentPage.value = index;
              _dotsAnimationController.forward().then((_) {
                _dotsAnimationController.reverse();
              });
              _parallaxController.forward().then((_) {
                _parallaxController.reverse();
              });
              HapticFeedback.mediumImpact();
            },
            physics: const BouncingScrollPhysics(),
            itemBuilder: (context, index) {
              return _buildImageItem(images[index], index);
            },
          ),
        );
      },
    );
  }

  /// Build individual image item with Hero animation and full screen zoom
  Widget _buildImageItem(String imageUrl, int index) {
    return GestureDetector(
      onTap: () {
        _stopAutoPlay();
        _openFullScreenImage(imageUrl, index);
      },
      onPanStart: (_) => _stopAutoPlay(),
      child: AnimatedBuilder(
        animation: _parallaxController,
        builder: (context, child) {
          return Transform.translate(
            offset: Offset(
              _parallaxController.value * 10 * (index % 2 == 0 ? 1 : -1),
              0,
            ),
            child: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: Hero(
                  tag: 'product_image_$index',
                  child: AppImage.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    fallbackNetworkUrl: 'https://images.pexels.com/photos/1190298/pexels-photo-1190298.jpeg',
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// Open full screen image with Hero animation
  void _openFullScreenImage(String imageUrl, int index) {
    isZooming.value = true;
    final images = _getProductImages();
    Get.to(
      () => _FullScreenImageViewer(
        images: images,
        initialIndex: index,
        onClose: () {
          isZooming.value = false;
          Timer(const Duration(milliseconds: 500), () {
            if (mounted) {
              isAutoPlaying.value = true;
              _startAutoPlay();
            }
          });
        },
      ),
      transition: Transition.fade,
      duration: const Duration(milliseconds: 300),
    );
  }

 
  /// Build enhanced dots indicator with 2030 animations
  Widget _buildDotsIndicator(List<String> images) {
    return Positioned(
      bottom: 18.h,
      left: 0,
      right: 0,
      child:  AnimatedBuilder(
        animation: _dotsAnimationController,
        builder: (context, child) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(images.length, (index) {
              final isActive = currentPage.value == index;
              final animationValue = _dotsAnimationController.value;

              final dot = Transform.scale(
                scale: isActive ? 1.0 + (0.1 * animationValue) : 1.0,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeInOutCubic,
                  width: isActive ? 22.w : 8.w,
                  height: 8.h,
                  decoration: BoxDecoration(
                    color: isActive
                        ? const Color(0xFF23545D)
                        : const Color(0xFFF6E4D5).withOpacity(0.6),
                    borderRadius: BorderRadius.circular(8.r),
                    boxShadow: isActive
                        ? [
                            BoxShadow(
                              color: const Color(0xFF23545D).withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ]
                        : null,
                  ),
                  child: isActive
                      ? Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r),
                            gradient: LinearGradient(
                              colors: [
                                const Color(0xFF23545D),
                                const Color(0xFF23545D).withOpacity(0.8),
                              ],
                            ),
                          ),
                        )
                      : null,
                ),
              );

              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  dot,
                  if (index < images.length - 1) SizedBox(width: 4.w), // ثابت 4 بكسل
                ],
              );
            }),
          );
        },
      ),
    );
  }

  /// Build image counter with enhanced styling
  Widget _buildImageCounter(List<String> images) {
    return PositionedDirectional(
      top: 40.h,
      end: 16.w,
      child: Obx(() => AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.75),
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: Colors.white.withOpacity(0.2),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Text(
          '${currentPage.value + 1}/${images.length}',
          style: TextStyle(
            color: Colors.white,
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      )),
    );
  }

  /// Build back button for the image slider
  Widget _buildBackButton() {
    return PositionedDirectional(
      top: 40.h,
      start: 16.w,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.blackColor.withOpacity(0.3),
          shape: BoxShape.circle,
        ),
        child: const BackButton(color: AppColors.whiteColor),
      ),
    );
  }
}

/// Full Screen Image Viewer with Hero Animation and Zoom
class _FullScreenImageViewer extends StatefulWidget {
  final List<String> images;
  final int initialIndex;
  final VoidCallback onClose;

  const _FullScreenImageViewer({
    required this.images,
    required this.initialIndex,
    required this.onClose,
  });

  @override
  State<_FullScreenImageViewer> createState() => _FullScreenImageViewerState();
}

class _FullScreenImageViewerState extends State<_FullScreenImageViewer> {
  late final PageController _controller = PageController(initialPage: widget.initialIndex);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Keep the same dark full image UI, enhance UX only: allow swipe prev/next while zoomed
          PhotoViewGallery.builder(
            pageController: _controller,
            backgroundDecoration: const BoxDecoration(color: Colors.black),
            itemCount: widget.images.length,
            builder: (context, index) {
              return PhotoViewGalleryPageOptions(
                imageProvider: NetworkImage(widget.images[index]),
                heroAttributes: PhotoViewHeroAttributes(tag: 'product_image_$index'),
                minScale: PhotoViewComputedScale.contained,
                maxScale: PhotoViewComputedScale.covered * 4.0,
                // Better gestures: double-tap zoom and panning enabled by default
              );
            },
            loadingBuilder: (context, event) => const Center(child: CircularProgressIndicator(color: Colors.white)),
          ),

          // Close button
          Positioned(
            top: MediaQuery.of(context).padding.top + 10.h,
            left: 16.w,
            child: GestureDetector(
              onTap: () {
                widget.onClose();
                Get.back();
              },
              child: Container(
                width: 44.w,
                height: 44.h,
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.4),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white.withOpacity(0.2), width: 1.5),
                ),
                child: Icon(Icons.close, color: Colors.white, size: 18.sp),
              ),
            ),
          ),

          // Keep UI minimal: remove counter overlay per request; UX improved via gestures only
        ],
      ),
    );
  }
}

/// Product Details Content (Fixed Layout Issues)
class _ProductDetailsContent extends StatelessWidget {
  final ProductDetailsController controller;

  const _ProductDetailsContent({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ProductHeader(product: controller.product),
          SizedBox(height: 16.h),
          _ProductDescription(product: controller.product),
          SizedBox(height: 16.h),
          _buildDivider(),
          SizedBox(height: 16.h),
          if (controller.product.isService == true)
            _DateTimeSelection(controller: controller),
          if (controller.product.isService == true) ...[
            SizedBox(height: 16.h),
            _buildDivider(),
            SizedBox(height: 16.h),
          ],
          _NotesSection(),
          SizedBox(height: 16.h),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      width: double.infinity,
      height: 0.5.h,
      color: const Color(0xFFA0ABBB),
    );
  }
}

/// Product Header with Title and Price (Fixed Positioning)
class _ProductHeader extends StatelessWidget {
  final ProductModel product;

  const _ProductHeader({required this.product});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTitle(),
        SizedBox(height: 8.h),
        _buildPriceSection(),
        if (product.isService == true) ...[
          SizedBox(height: 12.h),
          _buildServiceBadge(),
        ],
      ],
    );
  }

  Widget _buildTitle() {
    return Text(
      product.title ?? 'Complete Birthday Package'.tr,
      style: TextStyle(
        color: const Color(0xFF191D23),
        fontSize: 24.sp,
        fontWeight: FontWeight.w700,
        height: 1.20,
      ),
    );
  }

  Widget _buildPriceSection() {
    return PriceDisplayWidget(
      product: product,
      width: 200.w,
     );
  }

  Widget _buildServiceBadge() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: AppColors.goldColor,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        'service'.tr,
        style: TextStyle(
          color: Colors.white,
          fontSize: 12.sp,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

/// Product Description Section (Fixed Layout)
class _ProductDescription extends StatelessWidget {
  final ProductModel product;

  const _ProductDescription({required this.product});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'description'.tr,
          style: TextStyle(
            color: const Color(0xFF191D23),
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
            height: 1.20,
          ),
        ),
        SizedBox(height: 10.h),
        Text(
          product.description ?? 
          'product_description_placeholder'.tr,
          style: TextStyle(
            color: const Color(0xFF4B5768),
            fontSize: 16.sp,
            fontWeight: FontWeight.w400,
            height: 1.20,
          ),
        ),
      ],
    );
  }
}

/// Date and Time Selection Section (Fixed Layout)
/// Date and Time Selection Section (Fixed Layout)
class _DateTimeSelection extends StatelessWidget {
  final ProductDetailsController controller;

  const _DateTimeSelection({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Row(
          children: [
        Text(
          'select_date'.tr,
          style: TextStyle(
            color: const Color(0xFF191D23),
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
            height: 1.20,
          ),
      
        ),   Spacer() ,   GestureDetector(
      onTap: () => _showTimePickerBottomSheet(),
      child:_buildSelectedTimeChip()), ]),
        SizedBox(height: 16.h),
 
            _buildDateTrigger() ,
 
     
      
      ],
    );
  }

  Widget _buildDateTrigger() {
    return GestureDetector(
      onTap: () => _showTimePickerBottomSheet(),
      child: Obx(() => Row(
        children: [
         SvgPicture.asset('assets/images/clock.svg'),
          SizedBox(width: 4.w),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: 'next_available_booking'.tr,
                    style: TextStyle(
                      color: const Color(0xFF191D23),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                      height: 1.20,
                    ),
                  ),
                  TextSpan(
                    text: _getNextAvailableDate(),
                    style: TextStyle(
                      color: const Color(0xFF23545D),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                      height: 1.20,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      )),
    );
  }

  Widget _buildSelectedTimeChip() {
    return Obx(() => AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        border: Border.all(
          color: const Color(0xFFB8C0CC),
          width: 1,
        ),
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.arrow_drop_down ,
            color: const Color(0xFFB8C0CC),
            size: 16.sp,
          ),
          SizedBox(width: 4.w),
          Text(
            controller.selectedDateTimeText.isNotEmpty 
                ? _formatTimeText(controller.selectedDateTimeText).split('-').first.trim()
                : 'select_time'.tr,
            style: TextStyle(
              color: Colors.black,
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              height: 1.20,
            ),
          ),
          SizedBox(width: 4.w),
          SvgPicture.asset(
            'assets/images/celander.svg',
           
          ),
        ],
      ),
    ));
  }

  /// Get next available date from first item in list (not based on selection)
  String _getNextAvailableDate() {
    if (controller.availableDates.isNotEmpty) {
      final firstDate = controller.availableDates.first;
      if (firstDate.times?.isNotEmpty == true) {
        final dayName = firstDate.dateTitle ?? 'tuesday'.tr;
        final timeFrom = firstDate.times!.first.timeFrom ?? '7:10 PM';
        return _formatTimeText('$dayName, $timeFrom').trim();
      }
    }
    return 'date_placeholder'.tr;
  }

  /// Format time text based on language - Fixed Arabic formatting
  String _formatTimeText(String timeText) {
    // Check if the text contains Arabic time indicators
    bool isArabicTime = timeText.contains(RegExp(r'[صباحاًمساءًصباحامساءاصباحمساء]'));
    
    if (isArabicTime) {
      // Convert Arabic full words to short forms with proper formatting
      return timeText
          .replaceAll('صباحاً', ' ص')
          .replaceAll('صباحا', ' ص')
          .replaceAll('صباح', ' ص')
          .replaceAll('مساءً', ' م')
          .replaceAll('مساءا', ' م')
          .replaceAll('مساء', ' م')
          .replaceAll(RegExp(r'\s+'), ' ') // Clean multiple spaces
          .trim();
    } else {
      // Keep English AM/PM as is
      return timeText.trim();
    }
  }

  void _showTimePickerBottomSheet() {
    Get.bottomSheet(
      TimePickerBottomSheet(controller: controller),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withOpacity(0.5),
    );
  }
}

/// Notes Section (Fixed Layout)
class _NotesSection extends StatelessWidget {
  const _NotesSection();

  @override
  Widget build(BuildContext context) {
    final notesController = TextEditingController();
    final charCount = 0.obs;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'add_note'.tr,
          style: TextStyle(
            color: const Color(0xFF191D23),
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
            height: 1.20,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          width: double.infinity,
          height: 150.h,
          padding: EdgeInsetsDirectional.only(start: 0.w,end: 16.w,top: 0.w,bottom: 16.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(
              color: const Color(0xFFE2E8F0),
            ),
          ),
          child: Column(
            children: [
              Expanded(
                child: TextField(
                  controller: notesController,
                  maxLines: null,
                  maxLength: 150,
                  onChanged: (value) => charCount.value = value.length,
                  decoration: InputDecoration(
                    hintText: 'additional_notes_placeholder'.tr,
                    hintStyle: TextStyle(
                      color: const Color(0xFF64748B),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                     ),
                    border: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    counterStyle: TextStyle(
                      color: Colors.transparent,
                      fontSize: 0, // Hide counter text
                    ),
                    
                    counterText: '',
                  ),
                  style: TextStyle(
                    color: const Color(0xFF191D23),
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                   ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Obx(() => Text(
                    '${charCount.value}/150',
                    style: TextStyle(
                      color: const Color(0xFF64748B),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      height: 1.20,
                    ),
                  )),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Product Bottom Section (Fixed Button Implementation)
class _ProductBottomSection extends StatelessWidget {
  final ProductDetailsController controller;

  const _ProductBottomSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: const Color(0x149E9E9E),
            blurRadius: 4,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Obx(() => AppButton(
              text: controller.isAddingToCart 
                  ? 'adding_to_cart'.tr 
                  : 'add_to_cart'.tr,
              onClick: controller.canAddToCart ? controller.addToCart : () {},
              isLoading: controller.isAddingToCart,
              disabled: !controller.canAddToCart,
              color: controller.canAddToCart 
                  ? AppColors.goldColor 
                  : const Color(0xFFD0D5DD),
              textColor: controller.canAddToCart 
                  ? Colors.white 
                  : const Color(0xFF64748B),
              width: double.infinity,
              height: 50.h,
            )),
            SizedBox(height: 8.h),
           ],
        ),
      ),
    );
  }

  Widget _buildHomeIndicator() {
    return Container(
      width: 134.w,
      height: 5.h,
      decoration: BoxDecoration(
        color: const Color(0xFF171717),
        borderRadius: BorderRadius.circular(83.33.r),
      ),
    );
  }
}

/// Professional Time Picker Bottom Sheet (Fixed Implementation)
class TimePickerBottomSheet extends StatelessWidget {
  final ProductDetailsController controller;

  const TimePickerBottomSheet({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.8,
        minHeight: 400.h,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildHandle(),
          _buildHeader(),
          _buildContent(),
          _buildFooter(),
        ],
      ),
    );
  }

  Widget _buildHandle() {
    return Container(
      margin: EdgeInsets.only(top: 12.h),
      width: 66.w,
      height: 5.h,
      decoration: BoxDecoration(
        color: const Color(0xFF9EA2AE),
        borderRadius: BorderRadius.circular(2.5.r),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      height: 60.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              width: 24.w,
              height: 24.h,
              decoration: BoxDecoration(
                color: AppColors.surfaceColor,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                Icons.close,
                size: 16.sp,
                color: AppColors.textSecondary,
              ),
            ),
          ),
         
          SizedBox(width: 24.w),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return Expanded(
      child: Obx(() {
        if (controller.isLoadingTimeSlots) {
          return _buildLoadingState();
        }
        
        if (controller.hasTimeSlotsError) {
          return _buildErrorState();
        }
        
        if (controller.availableDates.isEmpty) {
          return _buildEmptyState();
        }
        
        return _buildDatesList();
      }),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            color: AppColors.goldColor,
            strokeWidth: 3,
          ),
          SizedBox(height: 16.h),
          Text(
            'loading_available_dates'.tr,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 16.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 48.sp,
              color: AppColors.errorColor,
            ),
            SizedBox(height: 16.h),
            Text(
              controller.timeSlotsErrorMessage,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 16.sp,
              ),
            ),
            SizedBox(height: 24.h),
            ElevatedButton(
              onPressed: controller.retryFetchTimeSlots,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.goldColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
              child: Text('retry'.tr),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.calendar_today_outlined,
              size: 48.sp,
              color: AppColors.textSecondary,
            ),
            SizedBox(height: 16.h),
            Text(
              'no_available_dates'.tr,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 16.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDatesList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.h),
          child: Text(
            'select_date'.tr,
            style: TextStyle(
              color: const Color(0xFF191D23),
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
              height: 1.5,
            ),
          ),
        ),
        SizedBox(height: 16.h),
        _buildDateOption(0, isFirst: true),
        
        SizedBox(height: 24.h),
        
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Text(
            'or_choose_another_time'.tr,
            style: TextStyle(
              color: const Color(0xFF191D23),
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
              height: 1.5,
            ),
          ),
        ),
        
        SizedBox(height: 16.h),
        
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: controller.availableDates.length > 1 ? controller.availableDates.length - 1 : 0,
            separatorBuilder: (_, __) => SizedBox(height: 8.h),
            itemBuilder: (_, index) => _buildDateOption(index + 1),
          ),
        ),
      ],
    );
  }

  Widget _buildDateOption(int index, {bool isFirst = false}) {
    if (index >= controller.availableDates.length) return const SizedBox();

    final date = controller.availableDates[index];
    final isSelected = controller.selectedDateIndex.value == index;

    return Padding(
      padding:isFirst ? EdgeInsetsDirectional.only(start: 30.w,  end: 30.w) : EdgeInsets.symmetric(horizontal: 16.w),
      child: GestureDetector(
        onTap: () => _selectDate(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 343,
          height: 60.h,
          decoration: BoxDecoration(
            color: isSelected 
                ? const Color(0xFFEAFBFF) 
                : Colors.white,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(
              width: isSelected ? 1.5 : 1,
              color: isSelected 
                  ? const Color(0xFF23545D) 
                  : const Color(0xFFD0D5DD),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
               

                _buildRadioButton(isSelected),
                  SizedBox(width: 10,),
                Expanded(
                  child: Text(
                    _getFormattedDateText(date),
                     style: TextStyle(
                      color: const Color(0xFF393939),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                      height: 1.2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRadioButton(bool isSelected) {
    return Container(
      width: 20.w,
      height: 20.h,
      decoration: BoxDecoration(
        color: const Color(0xFFFAFAFA),
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected ? const Color(0xFF23545D) : const Color(0xFF393939),
          width: 1,
        ),
      ),
      child: isSelected
          ? Center(
              child: Container(
                width: 14.w,
                height: 14.h,
                decoration: BoxDecoration(
                  color: const Color(0xFF23545D),
                  shape: BoxShape.circle,
                ),
              ),
            )
          : null,
    );
  }

  Widget _buildFooter() {
    return Container(
      width: double.infinity,
      height: 34.h,
      child: Center(
        child: Container(
          width: 134.w,
          height: 5.h,
          decoration: BoxDecoration(
            color: const Color(0xFF171717),
            borderRadius: BorderRadius.circular(83.33.r),
          ),
        ),
      ),
    );
  }

  void _selectDate(int index) {
    HapticFeedback.selectionClick();
    controller.selectDate(index);
    
    Future.delayed(const Duration(milliseconds: 300), () {
      Get.back();
    });
  }

  String _getFormattedDateText(DateSlot date) {
    if (date.times?.isNotEmpty == true) {
      final dayName = date.dateTitle ?? 'tuesday'.tr;
      final timeFrom = date.times!.first.timeFrom ?? '7:10 PM';
      final timeTo = date.times!.first.timeTo ?? '10:00 PM';
      
      // Format AM/PM to Arabic
      final formattedTimeFrom = timeFrom
          .replaceAll('AM', 'ص')
          .replaceAll('PM', 'م')
          .replaceAll('am', 'ص')
          .replaceAll('pm', 'م');
          
      final formattedTimeTo = timeTo
          .replaceAll('AM', 'ص')
          .replaceAll('PM', 'م')
          .replaceAll('am', 'ص')
          .replaceAll('pm', 'م');
          
      return '$dayName, $formattedTimeFrom - $formattedTimeTo';
    }
    return 'date_placeholder'.tr;
  }

}
