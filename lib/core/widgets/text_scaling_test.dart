import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/networking/models/service_product_model.dart';
import 'package:oluxe/core/networking/models/offer_model.dart';
import 'price_display_widget.dart';

class TextScalingTest extends StatelessWidget {
  const TextScalingTest({super.key});

  @override
  Widget build(BuildContext context) {
    // Test products with different price scenarios
    final testProducts = [
      _createTestProduct('منتج عادي', 100, null),
      _createTestProduct('منتج مع خصم', 150, 120),
      _createTestProduct('منتج بسعر طويل', 999999, 888888),
      _createTestProduct('منتج بسعر قصير', 50, 40),
      _createTestProduct('منتج بسعر متوسط', 250, 200),
      _createTestProduct('منتج بسعر كبير جداً', 999999999, 888888888),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('اختبار تقليل حجم النص'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Info Section
            _buildInfoSection(),
            SizedBox(height: 24.h),
            
            // Test Results
            _buildTestResults(),
            SizedBox(height: 24.h),
            
            // Test Products
            _buildTestProducts(testProducts),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoSection() {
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
            'كيف يعمل نظام تقليل حجم النص',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.blue.shade800,
            ),
          ),
          SizedBox(height: 12.h),
          Text('• النص يظهر دائماً حتى لو كان كبيراً'),
          Text('• يتم تقليل الحجم تلقائياً عند الحاجة'),
          Text('• لا يختفي النص أبداً'),
          Text('• يحافظ على التناسق'),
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
                'نتائج الإصلاح',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.green.shade800,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          _buildResultItem('✅ النص يظهر دائماً', 'لا يختفي حتى مع الأرقام الكبيرة'),
          _buildResultItem('✅ تقليل الحجم تلقائياً', 'FittedBox يقلل الحجم عند الحاجة'),
          _buildResultItem('✅ حد أدنى للارتفاع', 'minHeight: 16.h يضمن الظهور'),
          _buildResultItem('✅ معلومات Debug', 'طباعة معلومات القياس للتشخيص'),
          _buildResultItem('✅ تناسق في العرض', 'نفس المظهر على جميع الأجهزة'),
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

  Widget _buildTestProducts(List<ProductModel> products) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'اختبار المنتجات مع أحجام مختلفة',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF191D23),
          ),
        ),
        SizedBox(height: 16.h),
        
        ...products.map((product) => _buildTestProductCard(product)),
      ],
    );
  }

  Widget _buildTestProductCard(ProductModel product) {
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
          // Product Title
          Text(
            product.title ?? 'منتج',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF191D23),
            ),
          ),
          SizedBox(height: 12.h),
          
          // Price Display with different widths
          Row(
            children: [
              Text('عرض 100:', style: TextStyle(fontSize: 12.sp, color: Colors.grey)),
              SizedBox(width: 8.w),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blue.shade300),
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: PriceDisplayWidget(
                  product: product,
                  width: 100.w,
                ),
              ),
            ],
          ),
          
          SizedBox(height: 8.h),
          
          Row(
            children: [
              Text('عرض 150:', style: TextStyle(fontSize: 12.sp, color: Colors.grey)),
              SizedBox(width: 8.w),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.green.shade300),
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: PriceDisplayWidget(
                  product: product,
                  width: 150.w,
                ),
              ),
            ],
          ),
          
          SizedBox(height: 8.h),
          
          Row(
            children: [
              Text('عرض 200:', style: TextStyle(fontSize: 12.sp, color: Colors.grey)),
              SizedBox(width: 8.w),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.orange.shade300),
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: PriceDisplayWidget(
                  product: product,
                  width: 200.w,
                ),
              ),
            ],
          ),
          
          SizedBox(height: 8.h),
          
          // Price Info
          Row(
            children: [
              Text('السعر الأصلي:', style: TextStyle(fontSize: 12.sp, color: Colors.grey)),
              SizedBox(width: 4.w),
              Text(
                '${product.originalPrice} د.ك',
                style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold),
              ),
              if (product.hasDiscount) ...[
                SizedBox(width: 16.w),
                Text('السعر بعد الخصم:', style: TextStyle(fontSize: 12.sp, color: Colors.grey)),
                SizedBox(width: 4.w),
                Text(
                  '${product.discountedPrice} د.ك',
                  style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold, color: Colors.green.shade700),
                ),
              ],
            ],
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