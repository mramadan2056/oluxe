 
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/networking/models/order_model.dart';
import 'success_payment_state.dart';

class SuccessPaymentController extends GetxController with GetTickerProviderStateMixin {
  final SuccessPaymentState state = SuccessPaymentState();
  
  // Animation Controllers
  late AnimationController fadeController;
  late AnimationController slideController;
  late AnimationController scaleController;
  late AnimationController successIconController;
  
  // Animations
  late Animation<double> fadeAnimation;
  late Animation<Offset> slideAnimation;
  late Animation<double> scaleAnimation;
  late Animation<double> successIconAnimation;
  
  // Data
  OrderData? orderData;
  String? htmlContent;
  String paymentMethod = 'cash';
  bool isOnlinePayment = false;

  @override
  void onInit() {
    super.onInit();
    _initializeData();
    _initializeAnimations();
    _startAnimations();
  }

  void _initializeData() {
    final arguments = Get.arguments as OrderData;
    
    // استقبال البيانات من arguments
    orderData = arguments;
     
    print('✅ Order Data: ${orderData?.toJson()}');
    print('✅ Payment Method: $paymentMethod');
  }

  void _initializeAnimations() {
    // Fade Animation
    fadeController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );
    fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: fadeController, curve: Curves.easeOut),
    );

    // Slide Animation
    slideController = AnimationController(
      duration: Duration(milliseconds: 1000),
      vsync: this,
    );
    slideAnimation = Tween<Offset>(
      begin: Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: slideController, curve: Curves.elasticOut));

    // Scale Animation
    scaleController = AnimationController(
      duration: Duration(milliseconds: 600),
      vsync: this,
    );
    scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: scaleController, curve: Curves.bounceOut),
    );

    // Success Icon Animation
    successIconController = AnimationController(
      duration: Duration(milliseconds: 1200),
      vsync: this,
    );
    successIconAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: successIconController, curve: Curves.elasticOut),
    );
  }

  void _startAnimations() {
    Future.delayed(Duration(milliseconds: 300), () {
      fadeController.forward();
    });
    
    Future.delayed(Duration(milliseconds: 500), () {
      slideController.forward();
    });
    
    Future.delayed(Duration(milliseconds: 700), () {
      scaleController.forward();
    });
    
    Future.delayed(Duration(milliseconds: 900), () {
      successIconController.forward();
    });
  }

  String get orderNumber => orderData?.id?.toString() ?? '#21412';
  String get orderDate => '23 - 2 - 2025';
  String get totalAmount => '${orderData?.originalTotal ?? '230.99'} ${'kwd'.tr}';
  String get orderStatus =>  'جاري التنفيذ';
  
  String _formatOrderDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return '23 - 2 - 2025';
    
    try {
      final datePart = dateString.split(' ')[0];
      DateTime date;
      
      if (datePart.split('-')[0].length == 4) {
        date = DateTime.parse(datePart);
      } else {
        final parts = datePart.split('-');
        date = DateTime.parse('${parts[2]}-${parts[1]}-${parts[0]}');
      }
      
      return '${date.day} - ${date.month} - ${date.year}';
    } catch (e) {
      return dateString;
    }
  }

  @override
  void onClose() {
    fadeController.dispose();
    slideController.dispose();
    scaleController.dispose();
    successIconController.dispose();
    super.onClose();
  }
}
