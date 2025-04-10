import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/translation/all_translation.dart';
import 'package:toastification/toastification.dart';

void showErrorToast(BuildContext context, {String? errorMessage}) {
  toastification.dismissAll(delayForAnimation: false);
  toastification.show(
    context: context,
    showIcon: true,
    showProgressBar: false,
    type: ToastificationType.error,
    alignment: Alignment.bottomCenter,
    style: ToastificationStyle.fillColored,
    autoCloseDuration: const Duration(seconds: 3),
    borderRadius: BorderRadius.circular(12.0),
    description: Text(
      errorMessage ?? 'error_occurred'.tr,
      maxLines: 4,
      softWrap: true,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(color: Colors.white, fontSize: 12.sp),
    ),
  );
}

void showSuccessToast(BuildContext context, {String? successMessage}) {
  toastification.dismissAll(delayForAnimation: false);
  toastification.show(
    context: context,
    showIcon: true,
    showProgressBar: false,
    type: ToastificationType.success,
    alignment: Alignment.bottomCenter,
    style: ToastificationStyle.fillColored,
    autoCloseDuration: const Duration(seconds: 3),
    borderRadius: BorderRadius.circular(12.0),
    description: Text(
      successMessage ?? 'success'.tr,
      maxLines: 4,
      softWrap: true,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(color: Colors.white, fontSize: 12.sp),
    ),
  );
}
