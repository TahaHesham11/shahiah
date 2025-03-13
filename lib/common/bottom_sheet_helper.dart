import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/consts/app_colors.dart';
import '../core/helpers/extensions.dart';

class BottomSheetHelper {
  static Future<bool?> gShowModalBottomSheet({
    required BuildContext context,
    required Widget content,
    Color? backgroundColor,
    bool isPaddingAll = true,
    bool isHidden = false,
    double? maxHeight,
    double? maxWidth,
    bool barrierDismissible = true,
    Color? handleColor,
    bool disableMinimumHeight = false,
  }) async {
    return await showModalBottomSheet(
      isDismissible: barrierDismissible,
      isScrollControlled: true,
      context: context,
      backgroundColor: AppColors.kWhite,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(20.r),
          topLeft: Radius.circular(20.r),
        ),
      ),
      builder: (BuildContext context) {
        if (!isHidden) {
          return Padding(
            padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
            child: Container(
              width: MediaQuery.of(context).size.width,
              padding: const EdgeInsets.only(top: 15),
              height: maxHeight ?? 370.h,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    height: 5,
                    width: 50,
                    decoration: BoxDecoration(color: AppColors.textColor, borderRadius: BorderRadius.circular(20)),
                  ),
                  15.sbH,
                  Flexible(child: content),
                ],
              ),
            ),
          );
        } else {
          return Container(
            decoration: BoxDecoration(color: AppColors.kWhite, borderRadius: BorderRadius.circular(20)),
            padding: EdgeInsets.only(bottom: 24.h),
            child: content,
          );
        }
      },
    );
  }
}
