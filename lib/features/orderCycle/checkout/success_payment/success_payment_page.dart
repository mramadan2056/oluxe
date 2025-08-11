import 'dart:async';
 
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/networking/models/order_model.dart';
import 'package:oluxe/core/routes/app_pages.dart';
import 'package:oluxe/core/widgets/app_button.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'success_payment_controller.dart';

class SuccessPaymentPage extends StatefulWidget {
  @override
  State<SuccessPaymentPage> createState() => _SuccessPaymentPageState();
}

class _SuccessPaymentPageState extends State<SuccessPaymentPage> {
  final controller = Get.put(SuccessPaymentController());
  late final WebViewController? _webController;

  @override
  void initState() {
    super.initState();
    _webController = controller.htmlContent != null 
        ? _initWebController(controller.htmlContent!) 
        : null;
  }

  WebViewController _initWebController(String html) {
    final webController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadHtmlString(html);
    return webController;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F8F9),
      appBar: AppBar(title: Text('order_details'.tr,)),
      body: SafeArea(
        child: Column(
          children: [
             Expanded(
              child: controller.htmlContent != null
                  ? WebViewWidget(controller: _webController!)
                  : _buildSuccessContent(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

 
  Widget _buildSuccessContent() {
    return AnimatedBuilder(
      animation: controller.fadeAnimation,
      builder: (context, child) {
        return FadeTransition(
          opacity: controller.fadeAnimation,
          child: SlideTransition(
            position: controller.slideAnimation,
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                children: [
                  SizedBox(height: 16.h),
                  _buildSuccessSection(),
                  SizedBox(height: 16.h),
                  _buildOrderInfoCard(),
                  SizedBox(height: 8.h),
                  _buildOrderItemsSection(),
                  SizedBox(height: 8.h),
                  _buildPaymentSummaryCard(),
                  SizedBox(height: 20.h),

                 ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSuccessSection() {
    return AnimatedBuilder(
      animation: controller.successIconAnimation,
      builder: (context, child) {
        return ScaleTransition(
          scale: controller.successIconAnimation,
          child: Container(
            width: double.infinity,
            child: Column(
              children: [
                Container(
                  width: 64.w,
                  height: 64.h,
                  child: Icon(
                    Icons.check_circle,
                    size: 64.r,
                    color: Color(0xFF059669),
                  ),
                ),
                SizedBox(height: 12.h),
                Text(
                  'order_placed_successfully'.tr,
                  style: TextStyle(
                    color: Color(0xFF191D23),
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildOrderInfoCard() {
    return AnimatedBuilder(
      animation: controller.scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: controller.scaleAnimation.value,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8.r,
                  offset: Offset(0, 2.h),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                             SizedBox(width: 320,child:   Row(
                            mainAxisSize: MainAxisSize.max,
                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [    
                        Row(
                            
                            children: [        SvgPicture.asset('assets/svg/receipt-text_2.svg',
                              width: 24.w,
                              height: 24.h,
                            ),
                           Text(
                              '${'order_number'.tr} #${controller.orderNumber}',
                              style: TextStyle(
                                color: Color(0xFF393939),
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),]),
                         Spacer(),
                              Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                      decoration: BoxDecoration(
                        color: Color(0xFFFEF3C7),
                        borderRadius: BorderRadius.circular(15.r),
                        border: Border.all(
                          color: Color(0xFF92400E).withOpacity(0.2),
                          width: 0.75,
                        ),
                      ),
                      child: Text(
                        controller.orderStatus,
                        style: TextStyle(
                          color: Color(0xFF92400E),
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                            ]))
                          ],
                        ),
                        // SizedBox(height: 16.h),
                        // Text(
                        //   '${'order_date'.tr}: ${controller.orderDate}',
                        //   style: TextStyle(
                        //     color: Color(0xFF393939),
                        //     fontSize: 14.sp,
                        //     fontWeight: FontWeight.w700,
                        //     height: 1.2,
                        //   ),
                        // ),
                        SizedBox(height: 12.h),
                        Text(
                          '${'total_amount'.tr}: ${controller.totalAmount}',
                          style: TextStyle(
                            color: Color(0xFF393939),
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                            height: 1.2,
                          ),
                        ),
                      ],
                    ),
                   
                  ],
                ),
                SizedBox(height: 24.h),
                _buildOrderDetailsSection(),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildOrderDetailsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'order_details'.tr,
          style: TextStyle(
            color: Color(0xFF191D23),
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
            height: 1.2,
          ),
        ),
        SizedBox(height: 8.h),
        _buildInputField(
          'customer_name'.tr + ' *',
          controller.orderData?.name ?? 'Ahmed Mohamed',
        ),
        SizedBox(height: 8.h),
        _buildInputField(
          'phone_number'.tr + ' *',
          controller.orderData?.address?.mobile ?? '+96596888885',
        ),
        SizedBox(height: 8.h),
        _buildInputField(
          'room_number'.tr,
          controller.orderData?.address!.block ?? 'Khalid Ibn Al-Walid',
        ),
      ],
    );
  }

  Widget _buildInputField(String label, String value) {
    return Container(
      width: double.infinity,
      height: 60.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: Color(0xFFD0D5DD)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: label.replaceAll('*', '').trim(),
                  style: TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
                if (label.contains('*'))
                  TextSpan(
                    text: ' *',
                    style: TextStyle(
                      color: Color(0xFFEF4444),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      height: 1.2,
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            value,
            style: TextStyle(
              color: Color(0xFF191D23),
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderItemsSection() {
   final products = []; 
    //controller.orderData?.products ?? [];
    
    return Column(
      children: products.map((product) => 
        Padding(
          padding: EdgeInsets.only(bottom: 8.h),
          child: _buildOrderItem(product),
        )
      ).toList(),
    );
  }

  Widget _buildOrderItem(OrderProduct product) {
    return AnimatedBuilder(
      animation: controller.slideAnimation,
      builder: (context, child) {
        return SlideTransition(
          position: controller.slideAnimation,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4.r,
                  offset: Offset(0, 2.h),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 73.w,
                  height: 73.h,
                  decoration: BoxDecoration(
                    color: Color(0xFFF7F8F9),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.r),
                    child: product.image != null
                        ? Image.network(
                            product.image!,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: Color(0xFFF7F8F9),
                                child: Icon(
                                  Icons.image,
                                  color: Colors.grey,
                                  size: 30.r,
                                ),
                              );
                            },
                          )
                        : Icon(
                            Icons.image,
                            color: Colors.grey,
                            size: 30.r,
                          ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.title ?? 'Product',
                        style: TextStyle(
                          color: Color(0xFF191D23),
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                          height: 1.2,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        '${product.sellingPrice} ${'kwd'.tr}',
                        style: TextStyle(
                          color: Color(0xFF191D23),
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w700,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12.w),
                Text(
                  '${product.qty} X',
                  style: TextStyle(
                    color: Color(0xFFD33126),
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPaymentSummaryCard() {
    return AnimatedBuilder(
      animation: controller.scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: controller.scaleAnimation.value,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8.r,
                  offset: Offset(0, 2.h),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'payment_summary'.tr,
                  style: TextStyle(
                    color: Color(0xFF191D23),
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
                SizedBox(height: 16.h),
                _buildPaymentRow(
                  'subtotal'.tr,
                  '${controller.orderData?.originalTotal ?? '2'} ${'kwd'.tr}',
                ),
                SizedBox(height: 8.h),
                // _buildPaymentRow(
                //   'shipping'.tr,
                //   '${controller.orderData?.shipping ?? '0.5'} ${'kwd'.tr}',
                // ),
                SizedBox(height: 16.h),
                Container(
                  width: double.infinity,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'total_amount'.tr,
                        style: TextStyle(
                          color: Color(0xFF191D23),
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w700,
                          height: 1.2,
                        ),
                      ),
                      Text(
                        controller.totalAmount,
                        style: TextStyle(
                          color: Color(0xFF191D23),
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w700,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPaymentRow(String label, String amount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Color(0xFF191D23),
            fontSize: 16.sp,
            fontWeight: FontWeight.w400,
            height: 1.2,
          ),
        ),
        Text(
          amount,
          style: TextStyle(
            color: Color(0xFF191D23),
            fontSize: 16.sp,
            fontWeight: FontWeight.w400,
            height: 1.2,
          ),
        ),
      ],
    );
  }

  Widget _buildBottomNavigation() {
    return AnimatedBuilder(
      animation: controller.slideAnimation,
      builder: (context, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: Offset(0, 1),
            end: Offset.zero,
          ).animate(controller.slideController),
          child: Container(
            height: 110.h,
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  offset: Offset(0, -2.h),
                  blurRadius: 8.r,
                ),
              ],
            ),
            child: Column(
              children: [
                SizedBox(height: 10.h),
                Container(
                  padding: EdgeInsets.all(8.w),
                  child:   AppButton(onClick: () => Get.offAllNamed(Routes.mainNavigationScreen) , text: 'back_to_home'.tr, isHasGradient: true,)
                ),
                                SizedBox(height: 16.h),

                Container(
                  height: 5.h,
                  padding: EdgeInsets.symmetric( horizontal: 120.5.w),
                  child: Container(
                    width: 134.w,
                    height: 5.h,
                    decoration: BoxDecoration(
                      color: Color(0xFF171717),
                      borderRadius: BorderRadius.circular(83.333.r),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
