import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';

import '../core/consts/app_colors.dart';
import 'app_text.dart';

class ErrorStateWidget extends StatelessWidget {
  final void Function()? onRefresh;
  final String? errorMessage;
  final Color? backgroundColor;

  const ErrorStateWidget({
    super.key,
    this.onRefresh,
    this.errorMessage,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor ?? Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error, color: AppColors.kPrimary, size: 50),
                const SizedBox(height: 20),
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: AppText(
                    errorMessage ?? 'something_went_wrong_please_try_again'.tr(),
                    size: 16,
                    color: Colors.black87,
                    weight: FontWeight.w500,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 30),
                if (onRefresh != null)
                  ElevatedButton.icon(
                    onPressed: onRefresh,
                    icon: const Icon(Icons.refresh_rounded, color: AppColors.kWhite),
                    label: AppText('Retry'.tr(), color: AppColors.kWhite),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      backgroundColor: AppColors.kPrimary,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
