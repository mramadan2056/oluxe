import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/styles/text_styles.dart';

class CustomErrorWidget extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const CustomErrorWidget({
    super.key,
    required this.message,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: AppColors.greyTextColor,
            ),
            const SizedBox(height: 16),
            Text(
              'error_occurred'.tr,
              style: AppTextStyle.styleSize18Weight600.copyWith(
                color: AppColors.blackColor,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: AppTextStyle.styleSize14Weight400.copyWith(
                color: AppColors.greyTextColor,
              ),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: onRetry,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.goldColor,
                  foregroundColor: AppColors.whiteColor,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'try_again'.tr,
                  style: AppTextStyle.styleSize14Weight600,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
