 
import 'package:oluxe/core/networking/models/order_model.dart';

class SuccessPaymentState {
  OrderData? orderData;
  String? htmlContent;
  String paymentMethod = 'cash';
  bool isOnlinePayment = false;
  bool isLoading = false;
  
  SuccessPaymentState() {
    // Initialize variables
  }
}
