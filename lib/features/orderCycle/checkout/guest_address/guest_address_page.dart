import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/constants/app_colors.dart';
import 'package:oluxe/core/widgets/app_button.dart';
import 'package:oluxe/core/widgets/app_text_field.dart';
import 'package:oluxe/core/widgets/country_code_picker.dart';
import 'package:oluxe/features/orderCycle/checkout/guest_address/guest_address_controller.dart';
 
class GuestAddressPage extends StatelessWidget {
  const GuestAddressPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(GuestAddressController());

    return Scaffold(
           appBar: AppBar(
        title: Text('checkout'.tr),
        centerTitle: true,
       
      ),
      backgroundColor: const Color(0xFFF7F8F9),
      body: Column(
        children: [
       
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Form(
                key: controller.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      'delivery_address'.tr,
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 24.h),

                    // Name field
                    AppTextField(
                      controller: controller.nameCtrl,
                      hintText: 'name'.tr,
                      validator: controller.nameValidator,
                      keyboardType: TextInputType.text,
                    ),
                    SizedBox(height: 16.h),

                    // Phone field with country code
                    _buildPhoneField(controller),
                    SizedBox(height: 16.h),

                    // Email field
                    AppTextField(
                      controller: controller.emailCtrl,
                      hintText: 'email'.tr,
                      validator: controller.emailValidator,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    SizedBox(height: 16.h),

                    // Block field
                    AppTextField(
                      controller: controller.blockCtrl,
                      hintText: 'block'.tr,
                      validator: controller.requiredValidator,
                      keyboardType: TextInputType.text,
                    ),
                    SizedBox(height: 16.h),

                    // Street field
                    AppTextField(
                      controller: controller.streetCtrl,
                      hintText: 'street'.tr,
                      validator: controller.requiredValidator,
                      keyboardType: TextInputType.text,
                    ),
                    SizedBox(height: 16.h),

                    // Building field
                    AppTextField(
                      controller: controller.buildingCtrl,
                      hintText: 'building'.tr,
                      validator: controller.requiredValidator,
                      keyboardType: TextInputType.text,
                    ),
                    SizedBox(height: 16.h),

                    // Avenue field (optional)
                    AppTextField(
                      controller: controller.avenueCtrl,
                      hintText: 'avenue'.tr,
                      keyboardType: TextInputType.text,
                    ),
                    SizedBox(height: 16.h),

                    // Floor field (optional)
                    AppTextField(
                      controller: controller.floorCtrl,
                      hintText: 'floor'.tr,
                      keyboardType: TextInputType.text,
                    ),
                    SizedBox(height: 16.h),

                    // Flat field (optional)
                    AppTextField(
                      controller: controller.flatCtrl,
                      hintText: 'flat'.tr,
                      keyboardType: TextInputType.text,
                    ),
                    SizedBox(height: 16.h),

                    // Additional notes field (optional)
                    AppTextField(
                      controller: controller.additionsCtrl,
                      hintText: 'additional_notes'.tr,
                      keyboardType: TextInputType.multiline,
                     ),

                    SizedBox(height: 32.h),
                  ],
                ),
              ),
            ),
          ),
          _buildBottomSection(controller),
        ],
      ),
    );
  }



  /// Phone field with country code picker
  Widget _buildPhoneField(GuestAddressController controller) {
    return Container(
      height: 60.h,
     
      child: Row(
        children: [
          // Country Code Picker
          Obx(() => CountryCodePicker(
                initialCountry: controller.selectedCountry,
                 onChanged: (country) {
                  controller.setCountry(country);
                },
 
              )),
SizedBox(width: 8.w),
          // Divider
          Container(
            width: 1.w,
            height: 37.h,
            color: const Color(0xFFE5E7EB),
          ),

          // Phone Input
          Expanded(
            child: Container(
      height: 60.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: const Color(0xFFE5E7EB),
          width: 0.5,
        ),
        color: Colors.white,
      ),child : TextFormField(
              controller: controller.phoneCtrl,
              keyboardType: TextInputType.phone,
              style: TextStyle(
                fontSize: 16.sp,
                color: const Color(0xFF191D23),
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12.w,
                  vertical: 16.h,
                ),
                hintText: 'phone_number_hint'.tr,
                hintStyle: TextStyle(
                  fontSize: 16.sp,
                  color: const Color(0xFF64748B),
                ),
              ),
              validator: controller.phoneValidator,
            ),
          ),)
        ],
      ),
    );
  }

  Widget _buildBottomSection(GuestAddressController controller) {
    return Container(
      height: 130.h,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 20.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Obx(() => AppButton(
                text: controller.isSaving.value 
                    ? 'saving'.tr 
                    : 'save_and_continue'.tr,
                onClick: controller.isFormValid.value 
                    ? controller.saveGuestAddress 
                    : () {},
                isLoading: controller.isSaving.value,
                disabled: !controller.isFormValid.value,
                color: controller.isFormValid.value 
                    ? AppColors.goldColor 
                    : AppColors.disabledColor,
                textColor: controller.isFormValid.value 
                    ? AppColors.whiteColor 
                    : AppColors.textSecondary,
                width: double.infinity,
                height: 50.h,
              )),
            ),
            SizedBox(height: 8.h),
            // Home Indicator
            Container(
              width: 134.w,
              height: 5.h,
              decoration: BoxDecoration(
                color: const Color(0xFF171717),
                borderRadius: BorderRadius.circular(83.33.r),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
