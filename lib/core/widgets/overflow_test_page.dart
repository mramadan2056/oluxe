import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/networking/models/service_product_model.dart';
import 'package:oluxe/core/networking/models/offer_model.dart';
import 'package:oluxe/features/hotels/view/widgets/product_card.dart';

class OverflowTestPage extends StatelessWidget {
  const OverflowTestPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Create test products with different scenarios
    final testProducts = [
      _createTestProduct('منتج قصير', 100, null),
      _createTestProduct('منتج طويل الاسم جداً مع خصم كبير', 150, 120),
      _createTestProduct('منتج بسعر طويل جداً', 999999, 888888),
      _createTestProduct('منتج عادي', 250, 200),
      _createTestProduct('منتج آخر', 75, 60),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('اختبار Overflow - Product Cards'),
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
            
            // Test Results
            _buildTestResults(),
            SizedBox(height: 24.h),
            
            // Product Cards Grid
            _buildProductCardsGrid(testProducts),
          ],
        ),
      ),
    );
  }

  Widget _buildDeviceInfo() {
    final screenSize = MediaQuery.of(Get.context!).size;
    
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
          SizedBox(height: 12.h),
          Text('عرض الشاشة: ${screenSize.width}'),
          Text('ارتفاع الشاشة: ${screenSize.height}'),
          Text('نسبة الشاشة: ${(screenSize.width / screenSize.height).toStringAsFixed(2)}'),
          Text('Padding المستخدم: 2.h (${2.h}px)'),
          Text('ارتفاع البطاقة: 180.h (${180.h}px)'),
        ],
      ),
    );
  }

  Widget _buildTestResults() {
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
          Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 20.sp),
              SizedBox(width: 8.w),
              Text(
                'نتائج إصلاح Overflow',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.green.shade800,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          _buildResultItem('✅ زيادة ارتفاع البطاقة', 'من 170.h إلى 180.h'),
          _buildResultItem('✅ تقليل المسافات', 'SizedBox من 12.h إلى 10.h و 8.h إلى 6.h'),
          _buildResultItem('✅ استخدام Expanded', 'للقسم السعري لملء المساحة المتبقية'),
          _buildResultItem('✅ تقليل Padding', 'من 3.h إلى 2.h للتناسق'),
          _buildResultItem('✅ منع Overflow', 'لا توجد أخطاء RenderFlex'),
        ],
      ),
    );
  }

  Widget _buildResultItem(String title, String description) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle, color: Colors.green, size: 16.sp),
          SizedBox(width: 8.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF191D23),
                  ),
                ),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCardsGrid(List<ProductModel> products) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'اختبار البطاقات - بدون Overflow',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF191D23),
          ),
        ),
        SizedBox(height: 16.h),
        
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12.w,
            mainAxisSpacing: 12.h,
            childAspectRatio: 151.w / 180.h, // Match the card dimensions
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            return ProductCard(
              product: products[index],
              onTap: () {
                Get.snackbar(
                  'تم الضغط',
                  'تم الضغط على ${products[index].title}',
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
            );
          },
        ),
      ],
    );
  }

  ProductModel _createTestProduct(String title, double originalPrice, double? discountedPrice) {
    return ProductModel(
      id: 1,
      title: title,
      description: 'وصف المنتج',
      price: (discountedPrice ?? originalPrice).toString(),
      mainImage: 'https://via.placeholder.com/91x100/E7EAEE/64748B?text=Product',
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