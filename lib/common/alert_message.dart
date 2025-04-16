import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:toastification/toastification.dart';

import '../../core/helpers/translation/all_translation.dart';
import '../core/consts/app_colors.dart';

showToastNormal(String? message) {
  Fluttertoast.showToast(
    backgroundColor: AppColors.kBlack.withOpacity(0.8),
    textColor: Colors.white,
    msg: message.toString(),
    toastLength: Toast.LENGTH_SHORT,
    timeInSecForIosWeb: 2,
    gravity: ToastGravity.TOP,
  );
}

showErrorToastNormal(String? message) {
  Fluttertoast.showToast(
    backgroundColor: Colors.red,
    textColor: Colors.white,
    msg: message.toString(),
    toastLength: Toast.LENGTH_SHORT,
    timeInSecForIosWeb: 2,
    gravity: ToastGravity.TOP,
  );
}

showSuccessToastNormal(String? message) {
  Fluttertoast.showToast(
    backgroundColor: Colors.green,
    textColor: Colors.white,
    msg: message.toString(),
    toastLength: Toast.LENGTH_SHORT,
    timeInSecForIosWeb: 2,
    gravity: ToastGravity.TOP,
  );
}

void showErrorToast(BuildContext context, {String? msg, Alignment? alignment}) {
  toastification.dismissAll(delayForAnimation: false);
  toastification.show(
    context: context,
    showIcon: true,
    showProgressBar: false,
    type: ToastificationType.error,
    alignment: alignment ?? Alignment.bottomCenter,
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
