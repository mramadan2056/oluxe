import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/controller/cart_controller.dart';
import 'package:oluxe/core/controller/guest_user_controller.dart';
 import 'package:oluxe/core/networking/models/cart.dart';
import 'package:oluxe/core/networking/models/order_model.dart';
import 'package:oluxe/core/routes/app_pages.dart';
import 'package:oluxe/core/routes/arguments.dart';
 import 'package:oluxe/core/utlis.dart';
import 'package:oluxe/core/widgets/app_button.dart';
import 'package:oluxe/features/orderCycle/checkout/guest_address/guest_address_controller.dart';
import 'package:oluxe/core/networking/models/country_model.dart';
 

import 'order_summary_controller.dart';

class OrderSummaryPage extends StatefulWidget {
  @override
  State<OrderSummaryPage> createState() => _OrderSummaryPageState();
}

class _OrderSummaryPageState extends State<OrderSummaryPage> {
  final controller = Get.find<OrderSummaryController>();
  final cartController = Get.find<CartController>();
  final guestUserController = Get.find<GuestUserController>();
  final guestAddressController = Get.find<GuestAddressController>();

  late final TextEditingController couponController;
  String selectedPaymentMethod = 'online';

  @override
  void initState() {
    couponController = TextEditingController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8F9),
              appBar: AppBar(title: Text('checkout'.tr)),
      body: SafeArea(
        child: Column(
          children: [
             Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildOrderDetailsSection(),
                    SizedBox(height: 10.h),
                    _paymentMethodCard(),
                    SizedBox(height: 10.h),
                    _couponCard(),
                   ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _bottomSummarySection(),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment(0.00, 0.01),
          end: Alignment(1.00, 0.97),
          colors: [Color(0xFF0B1213), Colors.black],
        ),
      ),
      child: Column(
        children: [
        
          // Header content
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 4.h),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              child: Text(
                'checkout'.tr,
                 style: TextStyle(
                  color: const Color(0xFFF7F8F9),
                  fontSize: 20.sp,
                   fontWeight: FontWeight.w700,
                  height: 1.20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

// 2️⃣  REPLACE _buildOrderDetailsSection()
Widget _buildOrderDetailsSection() {
  return Obx(() {
    final address = guestAddressController.buildGuestAddress();
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(
            'order_details'.tr,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF191D23),
            ),
          ),
          SizedBox(height: 16.h),
          _customInputField(
            controller: guestAddressController.nameCtrl,
            label: 'customer_name'.tr + ' *',
            hint: address.name ?? '',
            keyboardType: TextInputType.name,
            validator: guestAddressController.nameValidator,
          ),
          SizedBox(height: 12.h),
          _phoneInputWithCountryCode(
            controller: guestAddressController.phoneCtrl,
            label: 'phone_number'.tr + ' *',
            hint:   '',
            keyboardType: TextInputType.phone,
            validator: guestAddressController.phoneValidator,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            selectedCountry: guestUserController.selectedCountry.value,
            onCountryTap: () async {
              TextEditingController searchController = TextEditingController();
              List<CountryModel> filteredCountries = List.from(guestUserController.countries);
              final selected = await showModalBottomSheet<CountryModel>(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (context) {
                  return DraggableScrollableSheet(
                    initialChildSize: 0.6,
                    minChildSize: 0.4,
                    maxChildSize: 0.95,
                    expand: false,
                    builder: (context, scrollController) {
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 16,
                              offset: Offset(0, -4),
                            ),
                          ],
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                        child: Column(
                          children: [
                            Container(
                              width: 40.w,
                              height: 5.h,
                              margin: EdgeInsets.only(bottom: 16.h),
                              decoration: BoxDecoration(
                                color: Colors.grey[300],
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                            ),
                            Text(
                              'choose_country_code'.tr,
                              style: TextStyle(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 16.h),
                            // Search bar
                            TextField(
                              controller: searchController,
                              onChanged: (value) {
                                filteredCountries = guestUserController.countries
                                  .where((c) => (c.name ?? '').toLowerCase().contains(value.toLowerCase()) || (c.key ?? '').contains(value))
                                  .toList();
                                (context as Element).markNeedsBuild();
                              },
                              decoration: InputDecoration(
                                prefixIcon: Icon(Icons.search, color: Color(0xFF4B5768)),
                                hintText: 'search_country_or_code'.tr,
                                hintStyle: TextStyle(fontSize: 14.sp, color: Color(0xFF4B5768)),
                                contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 12.w),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                  borderSide: BorderSide(color: Color(0xFFD0D5DD)),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                  borderSide: BorderSide(color: Color(0xFFD0D5DD)),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                  borderSide: BorderSide(color: Color(0xFFDB8300)),
                                ),
                              ),
                            ),
                            SizedBox(height: 16.h),
                            Expanded(
                              child: StatefulBuilder(
                                builder: (context, setState) {
                                  return ListView.separated(
                                    controller: scrollController,
                                    itemCount: filteredCountries.length,
                                    separatorBuilder: (_, __) => Divider(height: 1, color: Color(0xFFF7F8F9)),
                                    itemBuilder: (context, index) {
                                      final country = filteredCountries[index];
                                      return ListTile(
                                        contentPadding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
                                        leading: Text(country.flag ?? '', style: TextStyle(fontSize: 28)),
                                        title: Text(
                                          country.name ?? '',
                                          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16.sp),
                                        ),
                                        trailing: Text(
                                          '+${country.key}',
                                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp, color: Color(0xFF191D23)),
                                        ),
                                        onTap: () => Navigator.pop(context, country),
                                      );
                                    },
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              );
              if (selected != null) {
                guestUserController.setSelectedCountry(selected);
              }
            },
          ),
          SizedBox(height: 12.h),
          _customInputField(
            controller: guestAddressController.emailCtrl,
            label: 'email'.tr + ' *',
            hint: address.email ?? '',
            keyboardType: TextInputType.emailAddress,
            validator: guestAddressController.emailValidator,
          ),
          SizedBox(height: 12.h),
          _customInputField(
            controller: guestAddressController.flatCtrl,
            label: 'room_number'.tr + ' *',
            hint: address.flat ?? '',
            keyboardType: TextInputType.text,
            validator: guestAddressController.requiredValidator,
          ),
        ],
      ),
    );
  });
}

Widget _customInputField({
  required TextEditingController controller,
  required String label,
  required String hint,
  required TextInputType keyboardType,
  FormFieldValidator<String>? validator,
  List<TextInputFormatter>? inputFormatters,
}) {
  final bool isRequired = label.contains('*');
  final String labelText = label.replaceAll('*', '').trim();
  return SizedBox(
    width: 321.w,
    height: 51.h,
    child: TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      inputFormatters: inputFormatters,
      style: TextStyle(
        color: const Color(0xFF191D23),
        fontSize: 16.sp,
        fontWeight: FontWeight.w400,
        height: 1.20,
      ),
      decoration: InputDecoration(
        isDense: true,
        contentPadding: EdgeInsets.fromLTRB(16.w, 24.h, 16.w, 8.h),
        label: Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: labelText,
                style: TextStyle(
                  color: const Color(0xFF4B5768),
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                  height: 1.20,
                ),
              ),
              if (isRequired)
                TextSpan(
                  text: ' *',
                  style: TextStyle(
                    color: const Color(0xFFEF4444),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    height: 1.20,
                  ),
                ),
            ],
          ),
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: const BorderSide(width: 1, color: Color(0xFFD0D5DD)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: const BorderSide(width: 1, color: Color(0xFFD0D5DD)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: const BorderSide(width: 1.5, color: Color(0xFFDB8300)),
        ),
        hintText: hint,
        hintStyle: TextStyle(
          color: const Color(0xFF191D23),
          fontSize: 16.sp,
          fontWeight: FontWeight.w400,
          height: 1.20,
        ),
      ),
    ),
  );
}
// 3️⃣  ADD helper – single-row input builder
Widget _rowTextField({
  required TextEditingController controller,
  required String hint,
  required String label,
  required TextInputType keyboard,
  FormFieldValidator<String>? validator,
  List<TextInputFormatter>? inputFormatters,
  required InputDecoration decoration,
}) {
  return Row(
    children: [
      Expanded(
        child: TextFormField(
          controller: controller,
          keyboardType: keyboard,
          decoration: decoration.copyWith(hintText: hint),
          validator: validator,
          inputFormatters: inputFormatters,
          style: TextStyle(
            fontSize: 16.sp,
            color: const Color(0xFF191D23),
          ),
        ),
      ),
    ],
  );
}

  Widget _buildInputField(String label, String value) {
    return Container(
      width: double.infinity,
      height: 60.h,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          width: 1,
          color: const Color(0xFFD0D5DD),
        ),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Stack(
        children: [
          // Value text
          PositionedDirectional(
            start: 16.w,
            top: 24.h,
            child: Text(
              value,
               style: TextStyle(
                color: const Color(0xFF191D23),
                fontSize: 16.sp,
                 fontWeight: FontWeight.w400,
                height: 1.20,
              ),
            ),
          ),
          // Label text
          PositionedDirectional(
            start: 16.w,
            top: 8.h,
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: label.replaceAll('*', '').trim(),
                    style: TextStyle(
                      color: const Color(0xFF4B5768),
                      fontSize: 12.sp,
                       fontWeight: FontWeight.w700,
                      height: 1.20,
                    ),
                  ),
                  if (label.contains('*'))
                    TextSpan(
                      text: ' *',
                      style: TextStyle(
                        color: const Color(0xFFEF4444),
                        fontSize: 12.sp,
                         fontWeight: FontWeight.w700,
                        height: 1.20,
                      ),
                    ),
                ],
              ),
             ),
          ),
        ],
      ),
    );
  }

  Widget _paymentMethodCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(
            'payment_method'.tr,
             style: TextStyle(
              color: const Color(0xFF191D23),
              fontSize: 18.sp,
         
              fontWeight: FontWeight.w700,
              height: 1.20,
            ),
          ),
          SizedBox(height: 16.h),
          // Payment option
  Container(
  width: double.infinity,
  height: 60.h,
  decoration: BoxDecoration(
    color: Colors.white,
    border: Border.all(
      width: 1,
      color: const Color(0xFFD0D5DD),
    ),
    borderRadius: BorderRadius.circular(8.r),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.05),
        blurRadius: 4,
        offset: Offset(0, 2),
      ),
    ],
  ),
  child: Padding(
    padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 16.h),
    child: Row(
      children: [
        // Radio button
        Container(
          width: 20.w,
          height: 20.h,
          decoration: BoxDecoration(
            color: const Color(0xFFFAFAFA),
            border: Border.all(
              width: 1.5,
              color: const Color(0xFFDB8300),
            ),
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Center(
            child: Container(
              width: 14.w,
              height: 14.h,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment(0.00, 0.50),
                  end: Alignment(1.00, 0.50),
                  colors: [Color(0xFFDB8300), Color(0xFFF4C403)],
                ),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
        
        // Spacing between radio and text
        SizedBox(width: 10.w), // Equivalent to start: 94.w - 15.w - 20.w
        
        // Payment text
        Expanded(
          child: Text(
            'online_payment'.tr,
            style: TextStyle(
              color: const Color(0xFF393939),
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              height: 1.20,
            ),
          ),
        ),
        
        // SVG icon at the end
        SizedBox(
          width: 24.w,
          height: 24.h,
          child: SvgPicture.asset(
            'assets/images/payment_icon.svg',
            fit: BoxFit.contain,
           ),
        ),
      ],
    ),
  ),
)
       
        ],
      ),
    );
  }

  Widget _couponCard() {
    return Container(
      width: double.infinity,
      height: 109.h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Stack(
        children: [
          // Title
          PositionedDirectional(
            start: 17.w,
            top: 11.h,
            child: Text(
              'discount_code'.tr,
 
              style: TextStyle(
                color: const Color(0xFF191D23),
                fontSize: 18.sp,
              
                fontWeight: FontWeight.w800,
                height: 1.20,
              ),
            ),
          ),
          // Coupon input field
          Positioned(
            left: 11.w,
            top: 47.h,
            child: Container(
              width: 321.w,
              height: 51.h,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(
                  width: 1,
                  color: const Color(0xFFD0D5DD),
                ),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Stack(
                children: [
                  // Coupon input
                  PositionedDirectional(
                    start: 16.w,
                    top: 0.h,
                    child: Container(
                      width: 200.w,
                      height: 35.h,
                      child: TextField(
                        controller: couponController,
                         style: TextStyle(
                          color: const Color(0xFF191D23),
                          fontSize: 16.sp,
                      
                          fontWeight: FontWeight.w400,
                          height: 1.20,
                        ),
                        decoration: InputDecoration(
                          hintText: 'enter_coupon_code'.tr,
                          hintStyle: TextStyle(
                            color: const Color(0xFF191D23),
                            fontSize: 16.sp,
                      
                            fontWeight: FontWeight.w700,
                            height: 1.20,
                          ),
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                  ),
                  // Apply button
                  PositionedDirectional(
                    end: 14.w,
                    top: 15.h,
                    child: GestureDetector(
                      onTap: _applyCoupon,
                      child: Text(
                        'apply'.tr,
                         style: TextStyle(
                          color: const Color(0xFFDB8300),
                          fontSize: 18.sp,
                           fontWeight: FontWeight.w700,
                          height: 1.20,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bottomSummarySection() {
    return Obx(() {
      final cart = cartController.cartItems.value;
      final subtotal = cartController.cartSubtotal ?? 0.0;
       final total = cartController.cartTotal;

      return Container(
        width: double.infinity,
        padding: EdgeInsets.only(top: 8.h),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Color(0x149E9E9E),
              blurRadius: 4,
              offset: Offset(0, -4),
              spreadRadius: 0,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Price summary
            Container(
              width: 343.w,
              child: Column(
                children: [
                  // Subtotal
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                     
                      Text(
                        'subtotal'.tr,
                         style: TextStyle(
                          color: const Color(0xFF191D23),
                          fontSize: 16.sp,
                          
                          fontWeight: FontWeight.w400,
                          height: 1.20,
                        ),
                      ),
                       Text(
                        '${subtotal.toStringAsFixed(1)} ${'kwd'.tr}',
                        style: TextStyle(
                          color: const Color(0xFF191D23),
                          fontSize: 16.sp,
                           fontWeight: FontWeight.w400,
                          height: 1.20,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                    
                      Text(
                        'total'.tr,
                         style: TextStyle(
                          color: const Color(0xFF191D23),
                          fontSize: 20.sp,
                           fontWeight: FontWeight.w700,
                          height: 1.20,
                        ),
                      ),
                        Text(
                        '${total.toStringAsFixed(1)} ${'kwd'.tr}',
                        style: TextStyle(
                          color: const Color(0xFF191D23),
                          fontSize: 20.sp,
                           fontWeight: FontWeight.w700,
                          height: 1.20,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            // Checkout button
       Container(
  width: double.infinity,
  padding: EdgeInsets.symmetric(horizontal: 8.w),
  child: Column(
    children: [
      // Replace the Container button with AppButton
        Obx(() =>
               AppButton(
        onClick: _handleCheckout,
        text: 'continue_payment'.tr,
        width: 343.w,
        height: 50.h, // Adjust height as needed (was padding 14.h top/bottom)
        isHasGradient: true,
        gradientColors: const [Color(0xFFDB8300), Color(0xFFF4C403)],
        textColor: const Color(0xFFFDECE8),
        isLoading: controller.state.isLoading.value, // Add loading state
        disabled: controller.state.isLoading.value, // Disable during loading
        )),
      SizedBox(height: 8.h),
      // Home indicator
  
      SizedBox(height: 20.h),
    ],
  ),
),

          ],
        ),
      );
    });
  }

  void _applyCoupon() {
    if (couponController.text.trim().isEmpty) {
      Utils.showSnackBar('please_enter_coupon_code'.tr);
      return;
    }
    
    // Apply coupon logic here
    Utils.showSnackBar('coupon_applied_successfully'.tr);
  }

  void _handleCheckout() async {
    // Validation: all fields must not be empty
    if (guestAddressController.nameCtrl.text.trim().isEmpty ||
        guestAddressController.phoneCtrl.text.trim().isEmpty ||
        guestAddressController.emailCtrl.text.trim().isEmpty ||
        guestAddressController.flatCtrl.text.trim().isEmpty) {
      Utils.showSnackBar('please_fill_required_fields'.tr);
      return;
    }
    final guestAddress = guestAddressController.buildGuestAddress();
    
    // Prepare order data for guest checkout
    final orderData = {
      'user_token': guestUserController.currentGuestToken,
      'name': guestAddress.name ?? 'Test',
      'mobile': guestAddress.phone ?? '123123123',
      'email': guestAddress.email ?? 'test@test.com',
      'address[state]': 'Kuwait', // From selected country
      'address[block]': guestAddress.flat ?? 'test',
      'address[street]': guestAddress.name ?? 'test',
      'address[address]': guestAddress.name ?? 'test',
      'address[room_number]': guestAddress.flat ?? '123',
      'payment_method': selectedPaymentMethod,
      'coupon_code': couponController.text.trim(),
    };

    try {
      // Call your checkout API
      final response = await controller.createOrder(orderData);
      
      if (response.success) {
        // Navigate to payment gateway
   final result = await      Get.toNamed(
          Routes.WEBVIEW_PAYMENT,
          arguments: {MyArguments.URL: response.data?.url ?? ''},
        );
        if (result != null) {
          // Order completed successfully
          Utils.showSnackBar('order_completed_successfully'.tr);

          cartController.clearCart();
          Get.offAllNamed(Routes.SUCCESS_PAYMENT , arguments: OrderData.fromJson(result) );
        } else {
          // User cancelled payment
          Utils.showSnackBar('payment_cancelled'.tr);
        }
      } else {
        Utils.showSnackBar(response.message ?? 'checkout_error'.tr);
      }
    } catch (e) {
      Utils.showSnackBar('checkout_error'.tr);
    }
  }
}

Widget _phoneInputWithCountryCode({
  required TextEditingController controller,
  required String label,
  required String hint,
  required TextInputType keyboardType,
  FormFieldValidator<String>? validator,
  List<TextInputFormatter>? inputFormatters,
  required CountryModel? selectedCountry,
  required VoidCallback onCountryTap,
}) {
  final bool isRequired = label.contains('*');
  final String labelText = label.replaceAll('*', '').trim();
  return SizedBox(
    width: 321.w,
    height: 51.h,
    child: TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      inputFormatters: inputFormatters,
      style: TextStyle(
        color: const Color(0xFF191D23),
        fontSize: 16.sp,
        fontWeight: FontWeight.w400,
        height: 1.20,
      ),
      decoration: InputDecoration(
        isDense: true,
        contentPadding: EdgeInsets.fromLTRB(0, 24.h, 16.w, 8.h),
        label: Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: labelText,
                style: TextStyle(
                  color: const Color(0xFF4B5768),
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                  height: 1.20,
                ),
              ),
              if (isRequired)
                TextSpan(
                  text: ' *',
                  style: TextStyle(
                    color: const Color(0xFFEF4444),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    height: 1.20,
                  ),
                ),
            ],
          ),
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: const BorderSide(width: 1, color: Color(0xFFD0D5DD)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: const BorderSide(width: 1, color: Color(0xFFD0D5DD)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: const BorderSide(width: 1.5, color: Color(0xFFDB8300)),
        ),
        hintText: hint,
        hintStyle: TextStyle(
          color: const Color(0xFF191D23),
          fontSize: 16.sp,
          fontWeight: FontWeight.w400,
          height: 1.20,
        ),
        prefixIcon: GestureDetector(
          onTap: onCountryTap,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(width: 8.w),
              Text(
                selectedCountry?.flag ?? '',
                style: TextStyle(fontSize: 18),
              ),
              SizedBox(width: 4.w),
              Text(
                '+${selectedCountry?.key ?? '965'}',
                style: TextStyle(
                  color: const Color(0xFF191D23),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Icon(Icons.arrow_drop_down, size: 20, color: Color(0xFF191D23)),
              SizedBox(width: 4.w),
            ],
          ),
        ),
      ),
    ),
  );
}
