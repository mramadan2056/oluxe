import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/networking/models/service_product_model.dart';
import 'package:oluxe/core/networking/models/offer_model.dart';
import 'price_display_widget.dart';

class SimplifiedTest extends StatelessWidget {
  const SimplifiedTest({super.key});

  @override
  Widget build(BuildContext context) {
    // Test products with different price scenarios
    final testProducts = [
      _createTestProduct('Simple Product', 100, null),
      _createTestProduct('Product with Discount', 150, 120),
      _createTestProduct('Product with Long Price', 999999, 888888),
      _createTestProduct('Short Price Product', 50, 40),
      _createTestProduct('Medium Price Product', 250, 200),
      _createTestProduct('Very Large Price Product', 999999999, 888888888),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('Simplified Price Display Test'),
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
            'Simplified Price Display',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.blue.shade800,
            ),
          ),
          SizedBox(height: 12.h),
          Text('• No language checks - always left aligned'),
          Text('• Consistent text direction (LTR)'),
          Text('• Single layout for all cases'),
          Text('• Simplified code structure'),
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
                'Simplification Results',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.green.shade800,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          _buildResultItem('✅ No language checks', 'Always left aligned and LTR'),
          _buildResultItem('✅ Consistent layout', 'Same format for all cases'),
          _buildResultItem('✅ Simplified code', 'Removed complex language logic'),
          _buildResultItem('✅ Better performance', 'Less conditional checks'),
          _buildResultItem('✅ Easier maintenance', 'Single code path'),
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
          'Test Products - Simplified Display',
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
            product.title ?? 'Product',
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
              Text('Width 80:', style: TextStyle(fontSize: 12.sp, color: Colors.grey)),
              SizedBox(width: 8.w),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.red.shade300),
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: PriceDisplayWidget(
                  product: product,
                  width: 80.w,
                ),
              ),
            ],
          ),
          
          SizedBox(height: 8.h),
          
          Row(
            children: [
              Text('Width 120:', style: TextStyle(fontSize: 12.sp, color: Colors.grey)),
              SizedBox(width: 8.w),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blue.shade300),
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: PriceDisplayWidget(
                  product: product,
                  width: 120.w,
                ),
              ),
            ],
          ),
          
          SizedBox(height: 8.h),
          
          Row(
            children: [
              Text('Width 180:', style: TextStyle(fontSize: 12.sp, color: Colors.grey)),
              SizedBox(width: 8.w),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.green.shade300),
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: PriceDisplayWidget(
                  product: product,
                  width: 180.w,
                ),
              ),
            ],
          ),
          
          SizedBox(height: 8.h),
          
          Row(
            children: [
              Text('Width 250:', style: TextStyle(fontSize: 12.sp, color: Colors.grey)),
              SizedBox(width: 8.w),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.orange.shade300),
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: PriceDisplayWidget(
                  product: product,
                  width: 250.w,
                ),
              ),
            ],
          ),
          
          SizedBox(height: 8.h),
          
          // Price Info
          Row(
            children: [
              Text('Original Price:', style: TextStyle(fontSize: 12.sp, color: Colors.grey)),
              SizedBox(width: 4.w),
              Text(
                '${product.originalPrice} د.ك',
                style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold),
              ),
              if (product.hasDiscount) ...[
                SizedBox(width: 16.w),
                Text('Discounted Price:', style: TextStyle(fontSize: 12.sp, color: Colors.grey)),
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
      description: 'Product description',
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