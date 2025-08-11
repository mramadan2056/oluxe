import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/constants/app_colors.dart';
import 'package:oluxe/core/styles/text_styles.dart';

class ServicesErrorWidget extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const ServicesErrorWidget({
    super.key,
    required this.message,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 48,
            color: AppColors.greyTextColor,
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: AppTextStyle.styleSize14Weight400.copyWith(
              color: AppColors.greyTextColor,
            ),
            textAlign: TextAlign.center,
          ),
          if (onRetry != null) ...[
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: onRetry,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.goldColor,
                foregroundColor: AppColors.whiteColor,
              ),
              child: Text('try_again'.tr),
            ),
          ],
        ],
      ),
    );
  }
}
