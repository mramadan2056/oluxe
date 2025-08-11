import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';


class EmptyOrdersView extends StatefulWidget {
  final VoidCallback onRetry;

  const EmptyOrdersView({
    super.key,
    required this.onRetry,
  });

  @override
  State<EmptyOrdersView> createState() => _EmptyOrdersViewState();
}

class _EmptyOrdersViewState extends State<EmptyOrdersView>
    with TickerProviderStateMixin {
  late AnimationController _floatController;
  late AnimationController _pulseController;
  late Animation<double> _floatAnimation;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    
    _floatController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);
    
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _floatAnimation = Tween<double>(
      begin: -10.0,
      end: 10.0,
    ).animate(CurvedAnimation(
      parent: _floatController,
      curve: Curves.easeInOut,
    ));

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _floatController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Animated illustration
            AnimatedBuilder(
              animation: Listenable.merge([_floatAnimation, _pulseAnimation]),
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, _floatAnimation.value),
                  child: Transform.scale(
                    scale: _pulseAnimation.value,
                    child:    Container(
            width: 120.w,
            height: 120.h,
          child: Image.asset(
                'assets/images/empty_cart.png',
                width: 120.w,
                height: 120.h,
                fit: BoxFit.cover,
              ),
          )),
                );
              },
            ),
            
            SizedBox(height: 32.h),
            
            // Title
            Text(
              'no_orders_yet'.tr,
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF393939),
              ),
              textAlign: TextAlign.center,
            ),
            
            SizedBox(height: 16.h),
            
            // Description
            Text(
              'no_orders_description'.tr,
              style: TextStyle(
                fontSize: 16.sp,
                color: Colors.grey[600],
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            
            SizedBox(height: 40.h),
            
         
          ],
        ),
      ),
    );
  }
}
