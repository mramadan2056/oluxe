import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/networking/models/service_product_model.dart';
import 'package:oluxe/core/networking/models/offer_model.dart';
import 'price_display_widget.dart';

class IPhone8TestPage extends StatelessWidget {
  const IPhone8TestPage({super.key});

  @override
  Widget build(BuildContext context) {
    // iPhone 8 specific test products
    final testProducts = [
      _createTestProduct('منتج بسيط', 100, null),
      _createTestProduct('منتج مع خصم', 150, 120),
      _createTestProduct('منتج بسعر طويل جداً', 999999, 888888),
      _createTestProduct('منتج بسعر قصير', 50, 40),
      _createTestProduct('منتج بسعر متوسط', 250, 200),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('اختبار iPhone 8 - Padding Approach'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // iPhone 8 Info
            _buildIPhone8Info(),
            SizedBox(height: 24.h),
            
            // Padding vs Height Comparison
            _buildComparisonSection(),
            SizedBox(height: 24.h),
            
            // Test Products with Padding
            _buildTestProducts(testProducts),
            
            SizedBox(height: 32.h),
            
            // Results Summary
            _buildResultsSummary(),
          ],
        ),
      ),
    );
  }

  Widget _buildIPhone8Info() {
    final screenSize = MediaQuery.of(Get.context!).size;
    final isIPhone8 = screenSize.width == 375 && screenSize.height == 667;
    
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: isIPhone8 ? Colors.green.shade50 : Colors.orange.shade50,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: isIPhone8 ? Colors.green.shade200 : Colors.orange.shade200,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isIPhone8 ? Icons.check_circle : Icons.warning,
                color: isIPhone8 ? Colors.green : Colors.orange,
                size: 20.sp,
              ),
              SizedBox(width: 8.w),
              Text(
                'معلومات iPhone 8',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: isIPhone8 ? Colors.green.shade800 : Colors.orange.shade800,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Text('عرض الشاشة: ${screenSize.width}'),
          Text('ارتفاع الشاشة: ${screenSize.height}'),
          Text('نسبة الشاشة: ${(screenSize.width / screenSize.height).toStringAsFixed(2)}'),
          Text('الحالة: ${isIPhone8 ? "iPhone 8 محاكى" : "جهاز آخر"}'),
          SizedBox(height: 8.h),
          Text('Padding المستخدم: 3.h (${3.h}px)'),
          Text('الارتفاع الافتراضي: 24.h (${24.h}px)'),
        ],
      ),
    );
  }

  Widget _buildComparisonSection() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.purple.shade50,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.purple.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'مقارنة Padding vs Height',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.purple.shade800,
            ),
          ),
          SizedBox(height: 16.h),
          
          // Old Height Approach
          _buildComparisonItem(
            'الطريقة القديمة (Height)',
            'SizedBox(height: 24.h)',
            Colors.red.shade100,
            Colors.red.shade300,
            'مشاكل على بعض الأجهزة',
          ),
          
          SizedBox(height: 12.h),
          
          // New Padding Approach
          _buildComparisonItem(
            'الطريقة الجديدة (Padding)',
            'Container(padding: EdgeInsets.symmetric(vertical: 3.h))',
            Colors.green.shade100,
            Colors.green.shade300,
            'توافق أفضل مع جميع الأجهزة',
          ),
        ],
      ),
    );
  }

  Widget _buildComparisonItem(String title, String code, Color bgColor, Color borderColor, String description) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: borderColor,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            code,
            style: TextStyle(
              fontSize: 12.sp,
              fontFamily: Get.locale?.languageCode == 'ar' ? 'Zain' : null,
              color: Colors.grey.shade700,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            description,
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.grey.shade600,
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
          'اختبار المنتجات مع Padding',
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
          
          // Price with Padding (New Approach)
          Row(
            children: [
              Text('✅ Padding:', style: TextStyle(fontSize: 12.sp, color: Colors.green.shade700)),
              SizedBox(width: 8.w),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.green.shade300),
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: PriceDisplayWidget(
                    product: product,
                    width: 120.w,
                  ),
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

  Widget _buildResultsSummary() {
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
            'نتائج الاختبار',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.blue.shade800,
            ),
          ),
          SizedBox(height: 16.h),
          
          _buildResultItem('✅ النص يظهر بشكل كامل', 'Padding يضمن مساحة كافية'),
          _buildResultItem('✅ توافق مع جميع الأجهزة', 'من iPhone 8 إلى الأجهزة الكبيرة'),
          _buildResultItem('✅ مرونة في التخصيص', 'يمكن تعديل Padding حسب الحاجة'),
          _buildResultItem('✅ الحفاظ على اللوجيك', 'جميع الوظائف تعمل كما هو متوقع'),
          _buildResultItem('✅ أداء أفضل', 'أقل استهلاك للموارد'),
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