import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../constants/app_colors.dart';
import 'price_display_widget.dart';
import 'discount_badge_widget.dart';

class PriceWidgetsDemo extends StatelessWidget {
  const PriceWidgetsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Price Widgets Demo'),
        backgroundColor: AppColors.primaryColor,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('PriceDisplayWidget Examples'),
            SizedBox(height: 20.h),
            
            // Basic Examples
            _buildBasicExamples(),
            SizedBox(height: 30.h),
            
            // Dynamic Data Examples
            _buildDynamicExamples(),
            SizedBox(height: 30.h),
            
            // Discount Badge Examples
            _buildDiscountExamples(),
            SizedBox(height: 30.h),
            
            // Responsive Examples
            _buildResponsiveExamples(),
            SizedBox(height: 30.h),
            
            // Real-world Scenarios
            _buildRealWorldExamples(),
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

  Widget _buildBasicExamples() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Basic Price Display:', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600)),
        SizedBox(height: 8.h),
        
        // Regular price
        PriceDisplayWidget(
          originalPrice: 100,
          showDiscount: false,
        ),
        SizedBox(height: 12.h),
        
        // Price with discount
        PriceDisplayWidget(
          originalPrice: 125,
          discountedPrice: 100,
          showDiscount: true,
        ),
        SizedBox(height: 12.h),
        
        // Large price
        PriceDisplayWidget(
          originalPrice: 500,
          discountedPrice: 350,
          showDiscount: true,
          width: 200.w,
          height: 24.h,
        ),
      ],
    );
  }

  Widget _buildDynamicExamples() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Dynamic Data Examples:', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600)),
        SizedBox(height: 8.h),
        
        // Simulated product data
        _buildProductPriceExample('Product A', 150, 120, true),
        SizedBox(height: 12.h),
        
        _buildProductPriceExample('Product B', 200, null, false),
        SizedBox(height: 12.h),
        
        _buildProductPriceExample('Product C', 300, 240, true),
      ],
    );
  }

  Widget _buildProductPriceExample(String name, double originalPrice, double? discountedPrice, bool hasDiscount) {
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
            child: Text(
              name,
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
            ),
          ),
          PriceDisplayWidget(
            originalPrice: originalPrice,
            discountedPrice: discountedPrice,
            showDiscount: hasDiscount,
            width: 150.w,
            height: 18.h,
          ),
        ],
      ),
    );
  }

  Widget _buildDiscountExamples() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Discount Badge Examples:', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600)),
        SizedBox(height: 8.h),
        
        Row(
          children: [
            DiscountBadgeWidget(discountPercentage: 20),
            SizedBox(width: 12.w),
            DiscountBadgeWidget(
              discountPercentage: 30,
              backgroundColor: AppColors.goldColor,
            ),
            SizedBox(width: 12.w),
            DiscountBadgeWidget(
              discountPercentage: 50,
              backgroundColor: Colors.green,
              width: 50.w,
              height: 25.h,
            ),
          ],
        ),
        SizedBox(height: 16.h),
        
        // Price with discount badge
        PriceWithDiscountWidget(
          originalPrice: 200,
          discountedPrice: 150,
        ),
      ],
    );
  }

  Widget _buildResponsiveExamples() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Responsive Examples:', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600)),
        SizedBox(height: 8.h),
        
        // Small screen
        Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Column(
            children: [
              Text('Small Screen (320px)', style: TextStyle(fontSize: 12.sp)),
              SizedBox(height: 8.h),
              PriceDisplayWidget(
                originalPrice: 100,
                discountedPrice: 80,
                showDiscount: true,
                width: 120.w,
                height: 16.h,
              ),
            ],
          ),
        ),
        SizedBox(height: 12.h),
        
        // Medium screen
        Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: Colors.green.shade50,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Column(
            children: [
              Text('Medium Screen (375px)', style: TextStyle(fontSize: 12.sp)),
              SizedBox(height: 8.h),
              PriceDisplayWidget(
                originalPrice: 150,
                discountedPrice: 120,
                showDiscount: true,
                width: 170.w,
                height: 18.h,
              ),
            ],
          ),
        ),
        SizedBox(height: 12.h),
        
        // Large screen
        Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: Colors.orange.shade50,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Column(
            children: [
              Text('Large Screen (414px)', style: TextStyle(fontSize: 12.sp)),
              SizedBox(height: 8.h),
              PriceDisplayWidget(
                originalPrice: 200,
                discountedPrice: 160,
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

  Widget _buildRealWorldExamples() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Real-world Scenarios:', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600)),
        SizedBox(height: 8.h),
        
        // Product card simulation
        Container(
          width: 151.w,
          height: 170.h,
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8.r),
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
              // Product image placeholder
              Container(
                width: 91.w,
                height: 100.h,
                decoration: BoxDecoration(
                  color: const Color(0xFFE7EAEE),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Center(
                  child: Icon(Icons.image, size: 32.sp, color: Colors.grey),
                ),
              ),
              SizedBox(height: 12.h),
              
              // Product title
              Text(
                'Sample Product',
                style: TextStyle(
                  color: const Color(0xFF191D23),
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  height: 1.20,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 8.h),
              
              // Price with discount
              PriceDisplayWidget(
                originalPrice: 125,
                discountedPrice: 100,
                showDiscount: true,
                width: 130.w,
                height: 18.h,
              ),
            ],
          ),
        ),
        SizedBox(height: 20.h),
        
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
              // Product image
              Container(
                width: 60.w,
                height: 60.h,
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F8F9),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Center(
                  child: Icon(Icons.shopping_bag, size: 24.sp, color: Colors.grey),
                ),
              ),
              SizedBox(width: 12.w),
              
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Cart Item',
                      style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'Qty: 2',
                      style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              
              PriceDisplayWidget(
                originalPrice: 80,
                discountedPrice: 60,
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
} 