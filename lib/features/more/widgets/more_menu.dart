import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class MoreMenuItem extends StatefulWidget {
  final String title;
  final String? subtitle;
  final String icon;
  final VoidCallback onTap;
  final bool isFirst;
  final bool isLast;

  const MoreMenuItem({
    Key? key,
    required this.title,
    this.subtitle,
    required this.icon,
    required this.onTap,
    this.isFirst = false,
    this.isLast = false,
  }) : super(key: key);

  @override
  State<MoreMenuItem> createState() => _MoreMenuItemState();
}

class _MoreMenuItemState extends State<MoreMenuItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.98,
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
    final bool isArabic = Get.locale?.languageCode == 'ar';
    
    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                bottom: widget.isLast
                    ? BorderSide.none
                    : BorderSide(
                        color: const Color(0xFFF7F8F9),
                        width: 1.w,
                      ),
              ),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: widget.onTap,
                onTapDown: (_) => _animationController.forward(),
                onTapUp: (_) => _animationController.reverse(),
                onTapCancel: () => _animationController.reverse(),
                borderRadius: BorderRadius.vertical(
                  top: widget.isFirst ? Radius.circular(8.r) : Radius.zero,
                  bottom: widget.isLast ? Radius.circular(8.r) : Radius.zero,
                ),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
                  child: Row(
                    children: [
                      // Icon on the left
                     SvgPicture.asset('assets/images/${widget.icon}'),
                      SizedBox(width: 8.w),

                      // Content
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.title,
                              style: TextStyle(
                                color: const Color(0xFF191D23),
                                fontSize: 18.sp,
                               fontWeight: FontWeight.w400,
                               
                                height: 1.50,
                              ),
                            ),
                          ]
                        ),
                      ),
            if (widget.subtitle != null) ...[
                               Text(
                                widget.subtitle!,
                                style: TextStyle(
                                  color: const Color(0xFF4B5768),
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                  height: 1.20,
                                ),
                              ),
                        SizedBox(width: 4.w),
                          ],
      
                      // Arrow on the right
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: const Color(0xFF4B5768),
                        size: 16.sp,
                      ),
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
}
