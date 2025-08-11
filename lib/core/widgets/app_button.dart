import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_colors.dart';
import '../styles/text_styles.dart';
import 'app_loading.dart';

class AppButton extends StatelessWidget {
  final VoidCallback onClick;
  final VoidCallback? onLongPress;
  final Color? color;
  final String text;
  final bool isLoading;
  final bool disabled;
  final bool hasBorder;
  final Color? borderColor;
  final Color? textColor;
  final double? width;
  final double? height;

  final bool isHasGradient;
  final List<Color>? gradientColors;

  const AppButton({
    super.key,
    required this.onClick,
    required this.text,
    this.onLongPress,
    this.color = AppColors.goldColor,
    this.isLoading = false,
    this.disabled = false,
    this.hasBorder = false,
    this.borderColor = AppColors.blackColor,
    this.textColor,
    this.width,
    this.height,
    this.isHasGradient = false,
    this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    final buttonContent = isLoading
        ? AppLoading.circularProgressIndicator(color: AppColors.whiteColor)
        : Text(
            text,
            style: AppTextStyle.styleSize18Weight700.copyWith(
              color: textColor ?? AppColors.whiteColor,
            ),
          );

    if (isHasGradient) {
      final colors = (gradientColors?.isNotEmpty == true)
          ? gradientColors!
          : [AppColors.goldColor, AppColors.yellowColor];

      return SizedBox(
        height: height ?? 50.h,
        width: width ?? double.infinity,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: colors),
            borderRadius: BorderRadius.circular(6.r),
          ),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6.r),
              ),
            ),
            onPressed: disabled ? null : onClick,
            onLongPress: onLongPress,
            child: buttonContent,
          ),
        ),
      );
    }

    return SizedBox(
      height: height ?? 50.h,
      width: width ?? double.infinity,
      child: ElevatedButton(
        style: ButtonStyle(
          elevation: WidgetStateProperty.all<double>(0),
          backgroundColor: WidgetStateProperty.resolveWith<Color>(
            (Set<WidgetState> states) {
              if (disabled) return Colors.grey;
              return hasBorder ? Colors.white : (color ?? AppColors.goldColor);
            },
          ),
          side: WidgetStateProperty.resolveWith<BorderSide>(
            (Set<WidgetState> states) {
              if (hasBorder) {
                return BorderSide(
                  color: borderColor ?? Colors.black,
                  width: 1.0,
                );
              }
              return BorderSide.none;
            },
          ),
          shape: WidgetStateProperty.all<OutlinedBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6.r),
            ),
          ),
          fixedSize: WidgetStateProperty.all<Size>(
            Size(width ?? double.infinity, height ?? 50.h),
          ),
        ),
        onPressed: disabled ? null : onClick,
        onLongPress: onLongPress,
        child: buttonContent,
      ),
    );
  }
}
