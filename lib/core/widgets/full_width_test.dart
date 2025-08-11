import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../networking/models/service_product_model.dart';
import 'price_display_widget.dart';

class FullWidthTest extends StatelessWidget {
  const FullWidthTest({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('اختبار العرض الكامل 320'),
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
            
            // Width Test Section
            _buildWidthTestSection(),
            SizedBox(height: 24.h),
            
            // Price Examples Section
            _buildPriceExamplesSection(),
            SizedBox(height: 24.h),
            
            // Debug Info Section
            _buildDebugInfoSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoSection() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.blue.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'اختبار العرض الكامل 320',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.blue.shade800,
            ),
          ),
          SizedBox(height: 12.h),
          Text('• العرض الافتراضي: 320.w'),
          Text('• محاذاة يسارية دائمة'),
          Text('• سطر واحد فقط'),
          Text('• تحجيم ذكي للنص'),
        ],
      ),
    );
  }

  Widget _buildWidthTestSection() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.green.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'اختبار العرض',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.green.shade800,
            ),
          ),
          SizedBox(height: 16.h),
          
          // Full width test
          _buildWidthTestItem('عرض كامل 320', 320.w, Colors.blue),
          SizedBox(height: 12.h),
          
          // Custom width test
          _buildWidthTestItem('عرض مخصص 280', 280.w, Colors.orange),
          SizedBox(height: 12.h),
          
          // Small width test
          _buildWidthTestItem('عرض صغير 200', 200.w, Colors.purple),
          SizedBox(height: 12.h),
          
          // Large width test
          _buildWidthTestItem('عرض كبير 400', 400.w, Colors.red),
        ],
      ),
    );
  }

  Widget _buildWidthTestItem(String title, double width, Color color) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          SizedBox(height: 8.h),
          Container(
            width: width,
            child: PriceDisplayWidget(
              width: width,
              originalPrice: 125.0,
              discountedPrice: 100.0,
              showDiscount: true,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'العرض: ${width.toStringAsFixed(1)}',
            style: TextStyle(
              fontSize: 12.sp,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceExamplesSection() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.orange.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.orange.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'أمثلة الأسعار',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.orange.shade800,
            ),
          ),
          SizedBox(height: 16.h),
          
          // Single price
          _buildPriceExample('سعر واحد', 150.0, null, false),
          SizedBox(height: 12.h),
          
          // Discounted price
          _buildPriceExample('سعر مخفض', 200.0, 150.0, true),
          SizedBox(height: 12.h),
          
          // Large price
          _buildPriceExample('سعر كبير', 999.0, 799.0, true),
          SizedBox(height: 12.h),
          
          // Small price
          _buildPriceExample('سعر صغير', 25.0, 20.0, true),
        ],
      ),
    );
  }

  Widget _buildPriceExample(String title, double original, double? discounted, bool hasDiscount) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: Colors.grey.shade300),
      ),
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
          SizedBox(height: 8.h),
          PriceDisplayWidget(
            width: 320.w,
            originalPrice: original,
            discountedPrice: discounted,
            showDiscount: hasDiscount,
          ),
        ],
      ),
    );
  }

  Widget _buildDebugInfoSection() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.purple.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.purple.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'معلومات التصحيح',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.purple.shade800,
            ),
          ),
          SizedBox(height: 12.h),
          _buildDebugItem('العرض الافتراضي', '320.w'),
          _buildDebugItem('المحاذاة', 'يسارية دائمة'),
          _buildDebugItem('عدد الأسطر', 'سطر واحد فقط'),
          _buildDebugItem('التعامل مع الفائض', 'ellipsis'),
          _buildDebugItem('التحجيم', 'ذكي حسب العرض'),
          _buildDebugItem('الحد الأدنى للتحجيم', '50%'),
          _buildDebugItem('الحد الأقصى للتحجيم', '100%'),
        ],
      ),
    );
  }

  Widget _buildDebugItem(String title, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info, color: Colors.purple, size: 16.sp),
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
                  value,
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
} 