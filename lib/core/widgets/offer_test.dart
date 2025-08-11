import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../networking/models/offer_model.dart';
import '../networking/models/service_product_model.dart';
import 'price_display_widget.dart';

class OfferTest extends StatelessWidget {
  const OfferTest({super.key});

  @override
  Widget build(BuildContext context) {
    // Test data for OfferModel
    final Map<String, dynamic> offerData = {
      'type': 'amount',
      'offer_price': '100.000',
      'percentage': '25.0',
      'offer_percentage_price': null,
    };

    final offer = OfferModel.fromJson(offerData);
    
    // Test ProductModel with offer (has discount)
    final productWithOffer = ProductModel(
      id: 1,
      title: 'منتج مع عرض',
      price: '75.000',
      offer: offer,
    );

    // Test ProductModel without offer (no discount)
    final productWithoutOffer = ProductModel(
      id: 2,
      title: 'منتج بدون عرض',
      price: '100.000',
      offer: null,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('اختبار OfferModel - المنطق الجديد'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'اختبار المنطق الجديد: offer != null = hasDiscount',
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            SizedBox(height: 16.h),
            
            // Test OfferModel
            Card(
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('نوع العرض: ${offer.type}'),
                    Text('السعر الأصلي: ${offer.offerPrice}'),
                    Text('النسبة: ${offer.percentage}%'),
                    Text('هل هو مبلغ ثابت: ${offer.isAmountType}'),
                    Text('هل هو نسبة مئوية: ${offer.isPercentageType}'),
                  ],
                ),
              ),
            ),
            
            SizedBox(height: 24.h),
            
            Text(
              'منتج مع عرض (offer != null)',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            SizedBox(height: 8.h),
            
            // Test ProductModel with offer
            Card(
              color: Colors.green.withOpacity(0.1),
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('السعر الأصلي: ${productWithOffer.originalPrice}'),
                    Text('السعر الحالي: ${productWithOffer.discountedPrice}'),
                    Text('نسبة الخصم: ${productWithOffer.discountPercentage.toStringAsFixed(1)}%'),
                    Text('هل يوجد خصم: ${productWithOffer.hasDiscount}'),
                    Text('هل يوجد عرض: ${productWithOffer.hasOffer}'),
                    Text('العرض موجود: ${productWithOffer.offer != null}'),
                  ],
                ),
              ),
            ),
            
            SizedBox(height: 16.h),
            
            // Test PriceDisplayWidget with offer
            PriceDisplayWidget(
              product: productWithOffer,
              width: 200.w,
              height: 24.h,
            ),
            
            SizedBox(height: 24.h),
            
            Text(
              'منتج بدون عرض (offer == null)',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
            SizedBox(height: 8.h),
            
            // Test ProductModel without offer
            Card(
              color: Colors.red.withOpacity(0.1),
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('السعر الأصلي: ${productWithoutOffer.originalPrice}'),
                    Text('السعر الحالي: ${productWithoutOffer.discountedPrice}'),
                    Text('نسبة الخصم: ${productWithoutOffer.discountPercentage.toStringAsFixed(1)}%'),
                    Text('هل يوجد خصم: ${productWithoutOffer.hasDiscount}'),
                    Text('هل يوجد عرض: ${productWithoutOffer.hasOffer}'),
                    Text('العرض موجود: ${productWithoutOffer.offer != null}'),
                  ],
                ),
              ),
            ),
            
            SizedBox(height: 16.h),
            
            // Test PriceDisplayWidget without offer
            PriceDisplayWidget(
              product: productWithoutOffer,
              width: 200.w,
              height: 24.h,
            ),
            
            SizedBox(height: 24.h),
            
            Text(
              'المنطق الجديد:',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8.h),
            
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: Colors.blue),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('• إذا كان product.offer != null → يوجد خصم'),
                  Text('• إذا كان product.offer == null → لا يوجد خصم'),
                  Text('• hasDiscount = offer != null'),
                  Text('• hasOffer = offer != null'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
} 