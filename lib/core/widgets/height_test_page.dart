import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/networking/models/service_product_model.dart';
import 'package:oluxe/core/networking/models/offer_model.dart';
import 'price_display_widget.dart';

class HeightTestPage extends StatelessWidget {
  const HeightTestPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Create test products with different price scenarios
    final testProducts = [
      _createTestProduct('منتج بسيط', 100, null),
      _createTestProduct('منتج مع خصم', 150, 120),
      _createTestProduct('منتج بسعر طويل', 999999, 888888),
      _createTestProduct('منتج بسعر قصير', 50, 40),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('اختبار الارتفاع - Height Test'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Device Info
            _buildDeviceInfo(),
            SizedBox(height: 24.h),
            
            // Height Test Section
            _buildHeightTestSection(),
            SizedBox(height: 24.h),
            
            // Test Products
            ...testProducts.map((product) => _buildTestProduct(product)),
            
            SizedBox(height: 32.h),
            
            // Height Comparison
            _buildHeightComparison(),
          ],
        ),
      ),
    );
  }

  Widget _buildDeviceInfo() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.blue.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'معلومات الجهاز',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.blue.shade800,
            ),
          ),
          SizedBox(height: 8.h),
          Text('ارتفاع الشاشة: ${MediaQuery.of(Get.context!).size.height}'),
          Text('عرض الشاشة: ${MediaQuery.of(Get.context!).size.width}'),
          Text('ارتفاع Safe Area: ${MediaQuery.of(Get.context!).padding.top}'),
          Text('ارتفاع 18.h: ${18.h}'),
          Text('ارتفاع 24.h: ${24.h}'),
        ],
      ),
    );
  }

  Widget _buildHeightTestSection() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.green.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'اختبار الارتفاعات المختلفة',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.green.shade800,
            ),
          ),
          SizedBox(height: 16.h),
          
          // Test with old height (18.h)
          Row(
            children: [
              Text('ارتفاع 18.h:', style: TextStyle(fontSize: 14.sp)),
              SizedBox(width: 8.w),
              Container(
                width: 150.w,
                height: 18.h,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.red),
                  color: Colors.red.shade50,
                ),
                child: Center(
                  child: Text(
                    'قد يكون قصير جداً',
                    style: TextStyle(fontSize: 12.sp),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
          
          SizedBox(height: 8.h),
          
          // Test with new height (24.h)
          Row(
            children: [
              Text('ارتفاع 24.h:', style: TextStyle(fontSize: 14.sp)),
              SizedBox(width: 8.w),
              Container(
                width: 150.w,
                height: 24.h,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.green),
                  color: Colors.green.shade50,
                ),
                child: Center(
                  child: Text(
                    'أفضل للتوافق',
                    style: TextStyle(fontSize: 12.sp),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTestProduct(ProductModel product) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            product.title ?? 'منتج',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF191D23),
            ),
          ),
          SizedBox(height: 12.h),
          
          // Price with old height
          Row(
            children: [
              Text('ارتفاع 18.h:', style: TextStyle(fontSize: 12.sp, color: Colors.grey)),
              SizedBox(width: 8.w),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.red.shade300),
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: PriceDisplayWidget(
                  product: product,
                  width: 120.w,
                  height: 18.h,
                ),
              ),
            ],
          ),
          
          SizedBox(height: 8.h),
          
          // Price with new height
          Row(
            children: [
              Text('ارتفاع 24.h:', style: TextStyle(fontSize: 12.sp, color: Colors.grey)),
              SizedBox(width: 8.w),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.green.shade300),
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: PriceDisplayWidget(
                  product: product,
                  width: 120.w,
                  height: 24.h,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeightComparison() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.orange.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'مقارنة الارتفاعات',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.orange.shade800,
            ),
          ),
          SizedBox(height: 16.h),
          
          _buildComparisonRow('iPhone 8', '375x667', '24.h أفضل'),
          _buildComparisonRow('iPhone 12', '390x844', '24.h مناسب'),
          _buildComparisonRow('iPhone 14 Pro', '393x852', '24.h مناسب'),
          _buildComparisonRow('Android Small', '360x640', '24.h ضروري'),
          _buildComparisonRow('Android Large', '412x915', '24.h مناسب'),
        ],
      ),
    );
  }

  Widget _buildComparisonRow(String device, String resolution, String recommendation) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(device, style: TextStyle(fontSize: 14.sp)),
          ),
          Expanded(
            flex: 2,
            child: Text(resolution, style: TextStyle(fontSize: 14.sp, color: Colors.grey)),
          ),
          Expanded(
            flex: 3,
            child: Text(
              recommendation,
              style: TextStyle(fontSize: 14.sp, color: Colors.green.shade700),
            ),
          ),
        ],
      ),
    );
  }

  ProductModel _createTestProduct(String title, double originalPrice, double? discountedPrice) {
    return ProductModel(
      id: 1,
      title: title,
      description: 'وصف المنتج',
      price: (discountedPrice ?? originalPrice).toString(),
      mainImage: 'https://via.placeholder.com/100',
      type: 'product',
      offer: discountedPrice != null ? OfferModel(
        type: 'amount',
        offerPrice: discountedPrice.toString(),
        percentage: ((originalPrice - discountedPrice) / originalPrice * 100).toString(),
        offerPercentagePrice: null,
      ) : null,
    );
  }
} 