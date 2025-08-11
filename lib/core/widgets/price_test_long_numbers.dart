import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../networking/models/offer_model.dart';
import '../networking/models/service_product_model.dart';
import 'price_display_widget.dart';

class PriceTestLongNumbers extends StatelessWidget {
  const PriceTestLongNumbers({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('اختبار الأسعار الطويلة'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'اختبار الأسعار الطويلة مع تقليص الخط تلقائياً',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            SizedBox(height: 24.h),
            
            // Test 1: Short price with discount
            _buildTestSection(
              'سعر قصير مع خصم',
              ProductModel(
                id: 1,
                title: 'منتج قصير',
                price: '75.000',
                offer: OfferModel(
                  type: 'amount',
                  offerPrice: '100.000',
                  percentage: '25.0',
                  offerPercentagePrice: null,
                ),
              ),
              Colors.green,
            ),
            
            SizedBox(height: 24.h),
            
            // Test 2: Medium price with discount
            _buildTestSection(
              'سعر متوسط مع خصم',
              ProductModel(
                id: 2,
                title: 'منتج متوسط',
                price: '7500.000',
                offer: OfferModel(
                  type: 'amount',
                  offerPrice: '10000.000',
                  percentage: '25.0',
                  offerPercentagePrice: null,
                ),
              ),
              Colors.orange,
            ),
            
            SizedBox(height: 24.h),
            
            // Test 3: Long price with discount
            _buildTestSection(
              'سعر طويل مع خصم',
              ProductModel(
                id: 3,
                title: 'منتج طويل',
                price: '750000.000',
                offer: OfferModel(
                  type: 'amount',
                  offerPrice: '1000000.000',
                  percentage: '25.0',
                  offerPercentagePrice: null,
                ),
              ),
              Colors.red,
            ),
            
            SizedBox(height: 24.h),
            
            // Test 4: Very long price with discount
            _buildTestSection(
              'سعر طويل جداً مع خصم',
              ProductModel(
                id: 4,
                title: 'منتج طويل جداً',
                price: '75000000.000',
                offer: OfferModel(
                  type: 'amount',
                  offerPrice: '100000000.000',
                  percentage: '25.0',
                  offerPercentagePrice: null,
                ),
              ),
              Colors.purple,
            ),
            
            SizedBox(height: 24.h),
            
            // Test 5: Price without discount
            _buildTestSection(
              'سعر بدون خصم',
              ProductModel(
                id: 5,
                title: 'منتج بدون خصم',
                price: '1000000.000',
                offer: null,
              ),
              Colors.blue,
            ),
            
            SizedBox(height: 32.h),
            
            // Information about the feature
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: Colors.blue),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'مميزات العرض الجديد:',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text('• السعر والعملة في نفس السطر'),
                  Text('• تقليص الخط تلقائياً ليتناسب مع العرض'),
                  Text('• محاذاة للجهة اليمنى'),
                  Text('• دعم الأسعار الطويلة والقصيرة'),
                  Text('• عرض الخصم مع خط في الوسط'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTestSection(String title, ProductModel product, Color color) {
    return Card(
      color: color.withOpacity(0.1),
      child: Padding(
        padding: EdgeInsets.all(16.w),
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
            Text('السعر الأصلي: ${product.originalPrice}'),
            Text('السعر الحالي: ${product.discountedPrice}'),
            Text('هل يوجد خصم: ${product.hasDiscount}'),
            SizedBox(height: 12.h),
            
            // Test with different widths
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('عرض ضيق:', style: TextStyle(fontSize: 12.sp)),
                      SizedBox(height: 4.h),
                      PriceDisplayWidget(
                        product: product,
                        width: 120.w,
                        height: 20.h,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('عرض متوسط:', style: TextStyle(fontSize: 12.sp)),
                      SizedBox(height: 4.h),
                      PriceDisplayWidget(
                        product: product,
                        width: 180.w,
                        height: 20.h,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 12.h),
            
            // Test with wide width
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('عرض واسع:', style: TextStyle(fontSize: 12.sp)),
                SizedBox(height: 4.h),
                PriceDisplayWidget(
                  product: product,
                  width: 300.w,
                  height: 20.h,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
} 