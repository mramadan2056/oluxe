import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../networking/models/service_product_model.dart';

class PriceDisplayWidget extends StatelessWidget {
  final ProductModel? product;
  final double? originalPrice;
  final double? discountedPrice;
  String? currency;
  final bool showDiscount;
  final double? width;
  final double? height;

  PriceDisplayWidget({
    super.key,
    this.product,
    this.originalPrice,
    this.discountedPrice,
    String? currency,
    this.showDiscount = false,
    this.width,
    this.height,
  }) : currency = currency ?? _getCurrencyByLanguage();

  // Get currency based on current language
  static String _getCurrencyByLanguage() {
    final isArabic = Get.locale?.languageCode == 'ar';
    return isArabic ? 'د.ك' : 'KWD';
  }

  // Get font family based on language
  static String? _getFontFamily() {
    return 'Zain';
  }

  @override
  Widget build(BuildContext context) {
    // Take full width of 320
    final dynamicWidth = width ?? 320.w;
    
    return Container(
      width: dynamicWidth,
      padding: EdgeInsets.symmetric(vertical: 2.h),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return _buildPriceText(constraints.maxWidth);
        },
      ),
    );
  }

  Widget _buildPriceText(double maxWidth) {
    // Create text with fixed font sizes
    final textWidget = Text.rich(
      TextSpan(
        children: _buildTextSpans(),
      ),
      textAlign: _getTextAlign(),
      maxLines: 1, // Ensure only one line
      overflow: TextOverflow.ellipsis, // Handle overflow with ellipsis
    );

    // Measure if text fits
    final textPainter = TextPainter(
      text: textWidget.textSpan!,
      textDirection: _getTextDirection(),
      textAlign: _getTextAlign(),
      maxLines: 1, // Ensure only one line
    );
    
    textPainter.layout(maxWidth: maxWidth);
    
    // Debug: Print text width and max width
 
    
    // Calculate scale factor based on width
    final scaleFactor = _calculateScaleFactor(maxWidth);
    
    // Always use FittedBox to ensure text is always visible
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: _getAlignment(),
      child: Container(
        constraints: BoxConstraints(
          maxWidth: maxWidth,
          minHeight: 24.h, // Ensure minimum height for visibility
        ),
        child: Transform.scale(
          scale: scaleFactor,
          child: textWidget,
        ),
      ),
    );
  }

  // Get text alignment based on language
  TextAlign _getTextAlign() {
    final isArabic = Get.locale?.languageCode == 'ar';
    return isArabic ? TextAlign.right : TextAlign.left;
  }

  // Get text direction based on language
  TextDirection _getTextDirection() {
    final isArabic = Get.locale?.languageCode == 'ar';
    return isArabic ? TextDirection.rtl : TextDirection.ltr;
  }

  // Get alignment based on language
  Alignment _getAlignment() {
    final isArabic = Get.locale?.languageCode == 'ar';
    return isArabic ? Alignment.centerRight : Alignment.centerLeft;
  }

  // Calculate scale factor based on width
  double _calculateScaleFactor(double maxWidth) {
    // Base scale factor
    double scaleFactor = 1.0;
    
    // Scale down for larger widths to ensure single line
    if (maxWidth > 300.w) {
      scaleFactor = 0.6; // 40% smaller for large widths
    } else if (maxWidth > 250.w) {
      scaleFactor = 0.7; // 30% smaller for medium-large widths
    } else if (maxWidth > 200.w) {
      scaleFactor = 0.8; // 20% smaller for medium widths
    } else if (maxWidth > 150.w) {
      scaleFactor = 0.9; // 10% smaller for small-medium widths
    }
    
    // Ensure minimum scale factor
    scaleFactor = scaleFactor.clamp(0.5, 1.0);
    
    print('📏 Scale Factor: $scaleFactor for width: $maxWidth');
    
    return scaleFactor;
  }

  List<TextSpan> _buildTextSpans() {
    final List<TextSpan> spans = [];
    
    // Get prices from product or parameters
    final double original = originalPrice ?? _getOriginalPrice();
    final double discounted = discountedPrice ?? _getDiscountedPrice();
    final bool hasDiscount = showDiscount || _hasDiscount();
    final isArabic = Get.locale?.languageCode == 'ar';
    final fontFamily = _getFontFamily();

    if (hasDiscount) {
      if (isArabic) {
        // Arabic layout: Original Price / Discounted Price
        spans.add(
          TextSpan(
            text: '${original.toStringAsFixed(0)} $currency',
            style: TextStyle(
              color: const Color(0xFF191D23), // Neutral-900
              fontSize: 16.sp, // Original size
              fontWeight: FontWeight.w800,
              fontFamily: fontFamily,
              height: 1.20,
            ),
          ),
        );

        // Space
        spans.add(
          TextSpan(
            text: ' ',
            style: TextStyle(
              color: const Color(0xFF191D23), // Neutral-900
              fontSize: 16.sp, // Original size
              fontWeight: FontWeight.w700,
              fontFamily: fontFamily,
              height: 1.20,
            ),
          ),
        );

        // Separator
        spans.add(
          TextSpan(
            text: '/  ',
            style: TextStyle(
              color: const Color(0xFF191D23), // Neutral-900
              fontSize: 14.sp, // Original size
              fontWeight: FontWeight.w700,
              fontFamily: fontFamily,
              height: 1.20,
            ),
          ),
        );

        // Space
        spans.add(
          TextSpan(
            text: ' ',
            style: TextStyle(
              color: const Color(0xFF191D23), // Neutral-900
              fontSize: 12.sp, // Original size
              fontWeight: FontWeight.w400,
              fontFamily: fontFamily,
              height: 1.20,
            ),
          ),
        );

        // Discounted price with strikethrough
        spans.add(
          TextSpan(
            text: '${discounted.toStringAsFixed(0)} $currency',
            style: TextStyle(
              color: const Color(0xFF64748B), // Neutral-500
              fontSize: 14.sp, // Original size
              fontWeight: FontWeight.w400,
              fontFamily: fontFamily,
              decoration: TextDecoration.lineThrough,
              height: 1.20,
            ),
          ),
        );
      } else {
        // English layout: Original Price / Discounted Price
        spans.add(
          TextSpan(
            text: '${original.toStringAsFixed(0)} $currency',
            style: TextStyle(
              color: const Color(0xFF191D23), // Neutral-900
              fontSize: 16.sp, // Original size
              fontWeight: FontWeight.w800,
              fontFamily: fontFamily,
              height: 1.20,
            ),
          ),
        );

        // Space
        spans.add(
          TextSpan(
            text: ' ',
            style: TextStyle(
              color: const Color(0xFF191D23), // Neutral-900
              fontSize: 16.sp, // Original size
              fontWeight: FontWeight.w700,
              fontFamily: fontFamily,
              height: 1.20,
            ),
          ),
        );

        // Separator
        spans.add(
          TextSpan(
            text: '/  ',
            style: TextStyle(
              color: const Color(0xFF191D23), // Neutral-900
              fontSize: 14.sp, // Original size
              fontWeight: FontWeight.w700,
              fontFamily: fontFamily,
              height: 1.20,
            ),
          ),
        );

        // Space
        spans.add(
          TextSpan(
            text: ' ',
            style: TextStyle(
              color: const Color(0xFF191D23), // Neutral-900
              fontSize: 12.sp, // Original size
              fontWeight: FontWeight.w400,
              fontFamily: fontFamily,
              height: 1.20,
            ),
          ),
        );

        // Discounted price with strikethrough
        spans.add(
          TextSpan(
            text: '${discounted.toStringAsFixed(0)} $currency',
            style: TextStyle(
              color: const Color(0xFF64748B), // Neutral-500
              fontSize: 14.sp, // Original size
              fontWeight: FontWeight.w400,
              fontFamily: fontFamily,
              decoration: TextDecoration.lineThrough,
              height: 1.20,
            ),
          ),
        );
      }
    } else {
      // Single price display
      spans.add(
        TextSpan(
          text: '${original.toStringAsFixed(0)} $currency',
          style: TextStyle(
            color: const Color(0xFF191D23), // Neutral-900
            fontSize: 18.sp, // Original size
            fontWeight: FontWeight.w800,
            fontFamily: fontFamily,
            height: 1.20,
          ),
        ),
      );
    }

    return spans;
  }

  // Helper methods
  double _getOriginalPrice() {
    if (product != null) {
      return double.tryParse(product!.originalPrice) ?? 0;
    }
    return originalPrice ?? 0;
  }

  double _getDiscountedPrice() {
    if (product != null) {
      return double.tryParse(product!.discountedPrice) ?? 0;
    }
    return discountedPrice ?? 0;
  }

  bool _hasDiscount() {
    if (product != null) {
      return product!.hasDiscount;
    }
    return showDiscount;
  }
}
 
 