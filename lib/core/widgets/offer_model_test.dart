import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oluxe/core/networking/models/offer_model.dart';
import 'package:oluxe/core/networking/models/service_product_model.dart';
import 'package:oluxe/core/widgets/price_display_widget.dart';

class OfferModelTest extends StatelessWidget {
  const OfferModelTest({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('اختبار نموذج العرض الجديد'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('📦 اختبار OfferModel'),
            SizedBox(height: 16.h),
            _buildOfferModelTests(),
            
            SizedBox(height: 32.h),
            
            _buildSectionTitle('🛍️ اختبار ProductModel مع العرض'),
            SizedBox(height: 16.h),
            _buildProductModelTests(),
            
            SizedBox(height: 32.h),
            
            _buildSectionTitle('💰 اختبار PriceDisplayWidget'),
            SizedBox(height: 16.h),
            _buildPriceDisplayTests(),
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
        fontWeight: FontWeight.bold,
        color: Colors.blue[800],
      ),
    );
  }

  Widget _buildOfferModelTests() {
    // Test data for OfferModel
    final Map<String, dynamic> amountOfferData = {
      'type': 'amount',
      'offer_price': '50.000',
      'percentage': '33.333',
      'offer_percentage_price': null,
    };

    final Map<String, dynamic> percentageOfferData = {
      'type': 'percentage',
      'offer_price': null,
      'percentage': '25.0',
      'offer_percentage_price': '75.000',
    };

    final offer1 = OfferModel.fromJson(amountOfferData);
    final offer2 = OfferModel.fromJson(percentageOfferData);

    return Column(
      children: [
        _buildTestCard(
          'عرض مبلغ ثابت',
          'النوع: ${offer1.type}\nالسعر: ${offer1.offerPrice}\nالنسبة: ${offer1.percentage}%',
          Colors.green,
        ),
        SizedBox(height: 12.h),
        _buildTestCard(
          'عرض نسبة مئوية',
          'النوع: ${offer2.type}\nالنسبة: ${offer2.percentage}%\nالسعر بعد الخصم: ${offer2.offerPercentagePrice}',
          Colors.orange,
        ),
      ],
    );
  }

  Widget _buildProductModelTests() {
    // Test data for ProductModel with offer
    final Map<String, dynamic> productWithOfferData = {
      'id': 1,
      'title': 'منتج مع عرض',
      'description': 'وصف المنتج',
      'price': '75.000',
      'type': 'product',
      'main_image': 'https://example.com/image.jpg',
      'images': ['https://example.com/image1.jpg', 'https://example.com/image2.jpg'],
      'offer': {
        'type': 'amount',
        'offer_price': '100.000',
        'percentage': '25.0',
        'offer_percentage_price': null,
      },
    };

    final productWithOffer = ProductModel.fromJson(productWithOfferData);

    return Column(
      children: [
        _buildTestCard(
          'منتج مع عرض',
          'السعر الأصلي: ${productWithOffer.originalPrice}\nالسعر الحالي: ${productWithOffer.discountedPrice}\nنسبة الخصم: ${productWithOffer.discountPercentage.toStringAsFixed(1)}%\nهل يوجد خصم: ${productWithOffer.hasDiscount}',
          Colors.purple,
        ),
        SizedBox(height: 16.h),
        PriceDisplayWidget(
          product: productWithOffer,
          width: 200.w,
          height: 24.h,
        ),
      ],
    );
  }

  Widget _buildPriceDisplayTests() {
    return Column(
      children: [
        _buildTestCard(
          'عرض السعر مع خصم',
          'سعر أصلي: 100 د.ك\nسعر بعد الخصم: 75 د.ك',
          Colors.red,
        ),
        SizedBox(height: 12.h),
        PriceDisplayWidget(
          originalPrice: 100,
          discountedPrice: 75,
          showDiscount: true,
          width: 200.w,
          height: 24.h,
        ),
        
        SizedBox(height: 24.h),
        
        _buildTestCard(
          'عرض السعر بدون خصم',
          'سعر: 100 د.ك',
          Colors.blue,
        ),
        SizedBox(height: 12.h),
        PriceDisplayWidget(
          originalPrice: 100,
          showDiscount: false,
          width: 200.w,
          height: 24.h,
        ),
      ],
    );
  }

  Widget _buildTestCard(String title, String content, Color color) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            content,
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }
} 