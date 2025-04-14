import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import'package:fluttertoast/fluttertoast.dart';
import 'package:toastification/toastification.dart';

import '../../core/helpers/translation/all_translation.dart';

void showErrorToast(BuildContext context, {String? msg}) {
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
      msg ?? 'error_occurred'.tr,
      maxLines: 4,
      softWrap: true,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(color: Colors.white, fontSize: 12.sp),
    ),
  );
}

void showSuccessToast(BuildContext context, {String? msg}) {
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
      msg ?? 'success'.tr,
      maxLines: 4,
      softWrap: true,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(color: Colors.white, fontSize: 12.sp),
    ),
  );
}
