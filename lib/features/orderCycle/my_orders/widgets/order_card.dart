import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:oluxe/core/networking/models/order_model.dart';

class OrderCard extends StatefulWidget {
  final OrderData order;
  final VoidCallback onTap;
  final VoidCallback? onCancel;
  final VoidCallback? onReorder;

  const OrderCard({
    super.key,
    required this.order,
    required this.onTap,
    this.onCancel,
    this.onReorder,
  });

  @override
  State<OrderCard> createState() => _OrderCardState();
}

class _OrderCardState extends State<OrderCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _elevationAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.98,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _elevationAnimation = Tween<double>(
      begin: 2.0,
      end: 8.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

 

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Container(
            width: 343.w,
            margin: EdgeInsets.only(bottom: 8.h),
            child: Material(
              elevation: _elevationAnimation.value,
              borderRadius: BorderRadius.circular(8.r),
              color: Colors.white,
              child: InkWell(
                onTap: widget.onTap,
                onTapDown: (_) => _animationController.forward(),
                onTapUp: (_) => _animationController.reverse(),
                onTapCancel: () => _animationController.reverse(),
                borderRadius: BorderRadius.circular(8.r),
                child: Container(
                  padding: EdgeInsets.all(8.w),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Order details section
                                            _buildProductImage(),
SizedBox(width:  10.w,),
                     _buildOrderDetails(),
                   
                      
                    
                     ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildOrderDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Hotel/Store name
        _buildStoreName(),
        
        SizedBox(height: 12.h),
        
        // Order info and products count
        _buildOrderInfo(),
        
        SizedBox(height: 8.h),
        
        // Status badge
        _buildStatusBadge(),
      ],
    );
  }

  Widget _buildStoreName() {
    return Container(
      width: 180.w,
      child: Text(
        widget.order.name ?? 'store_name'.tr,
        style: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.bold,
          color: const Color(0xFF1A1C24), // Color(red: 0.10, green: 0.11, blue: 0.14)
         
          height: 1.2,
        ),
         maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildOrderInfo() {
    return Container(
      width: 180.w,
      height: 20.h,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
               Text(
            '${'order'.tr}: ${widget.order.id ?? ''} - ',
            style: TextStyle(
              fontSize: 14.sp,
              color: const Color(0xFF404A59), // Color(red: 0.25, green: 0.29, blue: 0.35)
               height: 1.2,
            ),
           ),
          // Products count
          Text(
            ' ${_getProductsCount()} ${'products'.tr} ',
            style: TextStyle(
              fontSize: 14.sp,
              color: const Color(0xFF404A59), // Color(red: 0.25, green: 0.29, blue: 0.35)
               height: 1.2,
            ),
           ),
          
          // Order number
      
        ],
      ),
    );
  }

  Widget _buildStatusBadge() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
        decoration: BoxDecoration(
            color: const Color(0xFFE8F4EF),
          borderRadius: BorderRadius.circular(24.r),
        ),
        child: Text(
           'preparing'.tr,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.bold,
                  color: const Color(0xFF065F46),
            height: 1.2,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildProductImage() {
    return Container(
      width: 73.w,
      height: 73.h,
      decoration: BoxDecoration(
        color: const Color(0xFFE8EAED), // Color(red: 0.91, green: 0.92, blue: 0.93)
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Stack(
        children: [
          // Placeholder for product image
          Center(
            child: Container(
              width: 65.w,
              height: 61.h,
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(8.r),
              ),
              // You can add NetworkImage or AssetImage here
              // child: widget.order.productImage != null 
              //     ? Image.network(widget.order.productImage!, fit: BoxFit.cover)
              //     : Icon(Icons.image, color: Colors.grey[400]),
            ),
          ),
        ],
      ),
    );
  }

  // Helper methods
  String _getProductsCount() {
    // Assuming you have products count in your order model
    return widget.order.productsAndServices!.length?.toString() ?? '0';
  }


  String _formatOrderDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) {
      return '-- - -- - ----';
    }
    
    try {
      DateTime date;
      
      if (dateString.contains('-')) {
        final parts = dateString.split(' ')[0];
        if (parts.split('-').length == 3) {
          final dateParts = parts.split('-');
          if (dateParts[0].length == 4) {
            date = DateTime.parse(parts);
          } else {
            date = DateTime.parse('${dateParts[2]}-${dateParts[1]}-${dateParts[0]}');
          }
        } else {
          date = DateTime.parse(dateString);
        }
      } else {
        date = DateTime.parse(dateString);
      }
      
      final bool isRTL = Get.locale?.languageCode == 'ar';
      
      if (isRTL) {
        return '${date.day.toString().padLeft(2, '0')} - ${date.month.toString().padLeft(2, '0')} - ${date.year}';
      } else {
        return '${date.month.toString().padLeft(2, '0')} - ${date.day.toString().padLeft(2, '0')} - ${date.year}';
      }
      
    } catch (e) {
      return dateString;
    }
  }
}
