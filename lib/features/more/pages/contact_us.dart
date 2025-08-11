 import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:oluxe/core/repositories/services_repository.dart';
import 'package:oluxe/core/networking/models/app_settings.dart';
import 'package:oluxe/core/networking/loading_state.dart';

class ContactUsPage extends StatelessWidget {
  ContactUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isRTL = Get.locale?.languageCode == 'ar';
    
    return Directionality(
      textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text("contact_us".tr),
        ),
        backgroundColor: Color(0xFFF7F8F9),
        body: Column(
          children: [
      
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                child: FutureBuilder<LoadingState<AppSettings>>(
                  future: ServicesRepository().getAppSettings(),
                  builder: (context, snapshot) {
                    final String whatsapp = snapshot.hasData && snapshot.data!.success
                        ? (snapshot.data!.data?.contactInfo.whatsapp ?? '96594971095')
                        : '96594971095';
                    final String mobile = snapshot.hasData && snapshot.data!.success
                        ? (snapshot.data!.data?.contactInfo.mobile ?? '+(965) 94971095')
                        : '+(965) 94971095';

                    return Column(
                  children: [
                    // Service subtitle
                 
                    
                    // Contact Options Container
                    Container(
                      child: Column(
                        children: [
                          // WhatsApp Contact Option
                          _buildContactOption(
                            icon: 'assets/images/whatsapp.svg', // أو استخدم Icons.chat
                            title: whatsapp,
                            onTap: () => _openWhatsApp(whatsapp),
                            isRTL: isRTL,
                          ),
                          
                          SizedBox(height: 8.h),
                          
                          // Phone Contact Option
                          _buildContactOption(
                            icon: 'assets/images/phones.svg', // أو استخدم Icons.phone
                            title: mobile,
                            onTap: () => _makePhoneCall(mobile),
                            isRTL: isRTL,
                          ),
                        ],
                      ),
                    ),
                    
                    Spacer(),
                  ],
                    );
                  },
                ),
              ),
            ),
            _buildBottomIndicator(),
          ],
        ),
      ),
    );
  }
  

  Widget _buildContactOption({
    required String icon,
    required String title,
    required VoidCallback onTap,
    required bool isRTL,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 343.w,
        height: 59.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.r),
          border: Border(
            bottom: BorderSide(
              color: Color(0xFFF7F8F9),
              width: 1,
            ),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Content (text + icon)
              Expanded(
                child: Row(
                  children: [
                    SvgPicture.asset(icon,width: 24,height: 24,fit: BoxFit.cover,),
                    SizedBox(width: 10,),
                    // Title text
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(

                          fontSize: 18.sp,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF191D23),
                          height: 1.2,
                        ),
                        textAlign: isRTL ? TextAlign.right : TextAlign.left,
                      ),
                    ),
                    
                 
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  // Removed unused _buildIconContainer
  
  Widget _buildBottomIndicator() {
    return Container(
      height: 34.h,
      padding: EdgeInsets.only(top: 20.h, bottom: 9.h),
      child: Center(
        child: Container(
          width: 134.w,
          height: 5.h,
          decoration: BoxDecoration(
            color: Color(0xFF171717),
            borderRadius: BorderRadius.circular(83.333.r),
          ),
        ),
      ),
    );
  }
  
  void _makePhoneCall(String phoneNumber) async {
    try {
      final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
      if (await canLaunchUrl(phoneUri)) {
        await launchUrl(phoneUri, mode: LaunchMode.externalApplication);
      } else {
        _showErrorSnackBar('unable_to_make_call'.tr);
      }
    } catch (e) {
      _showErrorSnackBar('error_occurred'.tr);
    }
  }
  
  void _openWhatsApp(String phoneNumber) async {
    try {
      final String message = 'hello_message'.tr;
      final Uri whatsappUri = Uri.parse(
        'https://wa.me/$phoneNumber?text=${Uri.encodeComponent(message)}'
      );
      
      if (await canLaunchUrl(whatsappUri)) {
        await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
      } else {
        _showErrorSnackBar('whatsapp_not_installed'.tr);
      }
    } catch (e) {
      _showErrorSnackBar('error_occurred'.tr);
    }
  }
  
  void _showErrorSnackBar(String message) {
    Get.snackbar(
      'error'.tr,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red.withOpacity(0.1),
      colorText: Colors.red,
      margin: EdgeInsets.all(16.w),
      borderRadius: 12.r,
      duration: Duration(seconds: 3),
    );
  }
}
