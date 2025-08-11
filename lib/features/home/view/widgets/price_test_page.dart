import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/constants/app_colors.dart';
import 'package:oluxe/core/networking/models/service_product_model.dart';
import 'package:oluxe/core/widgets/price_display_widget.dart';
import 'package:oluxe/core/widgets/discount_badge_widget.dart';

class PriceTestPage extends StatelessWidget {
  const PriceTestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('اختبار عرض الأسعار'),
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('🧪 اختبار PriceDisplayWidget'),
            SizedBox(height: 20.h),
            
            // Basic price tests
            _buildBasicPriceTests(),
            SizedBox(height: 30.h),
            
            // Large price tests
            _buildLargePriceTests(),
            SizedBox(height: 30.h),
            
            // Responsive tests
            _buildResponsiveTests(),
            SizedBox(height: 30.h),
            
            // Discount badge tests
            _buildDiscountBadgeTests(),
            SizedBox(height: 30.h),
            
            // Real scenarios
            _buildRealScenarios(),
            SizedBox(height: 30.h),
            
            // Interactive tests
            _buildInteractiveTests(),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.w700,
        color: const Color(0xFF191D23),
      ),
    );
  }

  Widget _buildBasicPriceTests() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('الأسعار الأساسية:', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600)),
        SizedBox(height: 12.h),
        
        _buildPriceTestCard('سعر عادي', 100, null, false),
        SizedBox(height: 8.h),
        
        _buildPriceTestCard('سعر مع خصم صغير', 125, 100, true),
        SizedBox(height: 8.h),
        
        _buildPriceTestCard('سعر مع خصم كبير', 500, 300, true),
      ],
    );
  }

  Widget _buildLargePriceTests() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('الأسعار الكبيرة (اختبار Responsive):', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600)),
        SizedBox(height: 12.h),
        
        _buildLargePriceTestCard('سعر كبير عادي', 1500, null, false),
        SizedBox(height: 12.h),
        
        _buildLargePriceTestCard('سعر كبير مع خصم', 2500, 1500, true),
        SizedBox(height: 12.h),
        
        _buildLargePriceTestCard('سعر ضخم', 5000, 3500, true),
      ],
    );
  }

  Widget _buildResponsiveTests() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('اختبارات Responsive:', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600)),
        SizedBox(height: 12.h),
        
        // Small screen simulation
        Container(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: Colors.blue.shade200),
          ),
          child: Column(
            children: [
              Text('شاشة صغيرة (320px)', style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600)),
              SizedBox(height: 8.h),
              PriceDisplayWidget(
                originalPrice: 1000,
                discountedPrice: 800,
                showDiscount: true,
                width: 120.w,
                height: 16.h,
              ),
            ],
          ),
        ),
        SizedBox(height: 12.h),
        
        // Medium screen simulation
        Container(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: Colors.green.shade50,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: Colors.green.shade200),
          ),
          child: Column(
            children: [
              Text('شاشة متوسطة (375px)', style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600)),
              SizedBox(height: 8.h),
              PriceDisplayWidget(
                originalPrice: 1500,
                discountedPrice: 1200,
                showDiscount: true,
                width: 170.w,
                height: 18.h,
              ),
            ],
          ),
        ),
        SizedBox(height: 12.h),
        
        // Large screen simulation
        Container(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: Colors.orange.shade50,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: Colors.orange.shade200),
          ),
          child: Column(
            children: [
              Text('شاشة كبيرة (414px)', style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600)),
              SizedBox(height: 8.h),
              PriceDisplayWidget(
                originalPrice: 2000,
                discountedPrice: 1600,
                showDiscount: true,
                width: 220.w,
                height: 20.h,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDiscountBadgeTests() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('اختبارات Discount Badge:', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600)),
        SizedBox(height: 12.h),
        
        Row(
          children: [
            DiscountBadgeWidget(discountPercentage: 10),
            SizedBox(width: 8.w),
            DiscountBadgeWidget(discountPercentage: 25, backgroundColor: Colors.red),
            SizedBox(width: 8.w),
            DiscountBadgeWidget(
              discountPercentage: 50,
              backgroundColor: AppColors.goldColor,
              width: 50.w,
              height: 25.h,
            ),
          ],
        ),
        SizedBox(height: 16.h),
        
        // Price with discount badge
        PriceWithDiscountWidget(
          originalPrice: 2000,
          discountedPrice: 1500,
          width: double.infinity,
          height: 24.h,
        ),
      ],
    );
  }

  Widget _buildRealScenarios() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('سيناريوهات حقيقية:', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600)),
        SizedBox(height: 12.h),
        
        // Product card simulation
        Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              Text(
                'منتج تجريبي',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 12.h),
              PriceDisplayWidget(
                originalPrice: 1800,
                discountedPrice: 1400,
                showDiscount: true,
                width: 150.w,
                height: 18.h,
              ),
            ],
          ),
        ),
        SizedBox(height: 16.h),
        
        // Cart item simulation
        Container(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Row(
            children: [
              Container(
                width: 60.w,
                height: 60.h,
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F8F9),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(Icons.shopping_bag, size: 24.sp, color: Colors.grey),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('عنصر في السلة', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600)),
                    Text('الكمية: 2', style: TextStyle(fontSize: 12.sp, color: Colors.grey)),
                  ],
                ),
              ),
              PriceDisplayWidget(
                originalPrice: 800,
                discountedPrice: 600,
                showDiscount: true,
                width: 100.w,
                height: 16.h,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInteractiveTests() {
    return Builder(
      builder: (context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('اختبارات تفاعلية:', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600)),
          SizedBox(height: 12.h),
          
          Row(
            children: [
              Expanded(
                child: _buildInteractiveButton(
                  'اختبار السعر العادي',
                  Colors.blue,
                  () => _showPriceDialog(context, 1000, null, false),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: _buildInteractiveButton(
                  'اختبار السعر مع الخصم',
                  Colors.green,
                  () => _showPriceDialog(context, 2000, 1500, true),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          
          Row(
            children: [
              Expanded(
                child: _buildInteractiveButton(
                  'اختبار السعر الكبير',
                  Colors.orange,
                  () => _showPriceDialog(context, 5000, 3500, true),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: _buildInteractiveButton(
                  'اختبار السعر الضخم',
                  Colors.red,
                  () => _showPriceDialog(context, 10000, 7000, true),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPriceTestCard(String title, double originalPrice, double? discountedPrice, bool hasDiscount) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(title, style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600)),
          ),
          PriceDisplayWidget(
            originalPrice: originalPrice,
            discountedPrice: discountedPrice,
            showDiscount: hasDiscount,
            width: 120.w,
            height: 18.h,
          ),
        ],
      ),
    );
  }

  Widget _buildLargePriceTestCard(String title, double originalPrice, double? discountedPrice, bool hasDiscount) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700)),
          SizedBox(height: 12.h),
          PriceDisplayWidget(
            originalPrice: originalPrice,
            discountedPrice: discountedPrice,
            showDiscount: hasDiscount,
            width: double.infinity,
            height: 28.h,
          ),
        ],
      ),
    );
  }

  Widget _buildInteractiveButton(String text, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  void _showPriceDialog(BuildContext context, double originalPrice, double? discountedPrice, bool hasDiscount) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('اختبار عرض السعر'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('السعر الأصلي: ${originalPrice.toStringAsFixed(0)} د.ك'),
            if (hasDiscount && discountedPrice != null) ...[
              SizedBox(height: 8.h),
              Text('السعر بعد الخصم: ${discountedPrice.toStringAsFixed(0)} د.ك'),
              SizedBox(height: 8.h),
              Text('نسبة الخصم: ${((originalPrice - discountedPrice) / originalPrice * 100).toStringAsFixed(0)}%'),
            ],
            SizedBox(height: 16.h),
            PriceDisplayWidget(
              originalPrice: originalPrice,
              discountedPrice: discountedPrice,
              showDiscount: hasDiscount,
              width: 200.w,
              height: 24.h,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('إغلاق'),
          ),
        ],
      ),
    );
  }
} 