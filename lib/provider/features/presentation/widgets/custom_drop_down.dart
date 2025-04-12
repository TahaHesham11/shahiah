import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/app_text.dart';
import '../../../../core/consts/app_colors.dart';

class DropDown<T> extends StatelessWidget {
  final List<T>? list;
  final Widget Function(BuildContext, T, bool)? headerBuilder;
  final Widget Function(BuildContext, T, bool, void Function())? listItemBuilder;
  final dynamic Function(T?)? onChanged;
  final String hintText;
  final double start, end, top, bottom;
  final double startPadding, endPadding, topPadding, bottomPadding;
  final String? Function(T?)? validator;
  final Color? color;
  final int maxLines;
  final List<BoxShadow>? boxShadow;
  final BoxBorder? border;
  final Color? iconColor;
  final Color? closedIconColor;
  final Color? colorText;
  final Widget? icon;

  final BorderRadiusGeometry? borderRadius;
  const DropDown({
    super.key,
    this.validator,
    this.icon,
    this.border,
    this.boxShadow,
    this.color,
    this.maxLines = 1,
    this.borderRadius,
    this.colorText,
    this.iconColor,
    this.closedIconColor,
    required this.list,
    this.headerBuilder,
    this.listItemBuilder,
    required this.hintText,
    this.onChanged,
    this.start = 0,
    this.end = 0,
    this.top = 0,
    this.bottom = 0,
    this.startPadding = 0,
    this.endPadding = 0,
    this.topPadding = 0,
    this.bottomPadding = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsetsDirectional.only(
        start: start,
        end: end,
        top: top,
        bottom: bottom,
      ),
      padding: EdgeInsetsDirectional.only(
        start: startPadding,
        end: endPadding,
        top: topPadding,
        bottom: bottomPadding,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomDropdown<T>(
            // closedHeaderPadding: EdgeInsets.symmetric(horizontal: 4.r),
            maxlines: maxLines,
            validator: validator,
            items: list,
            hintText: hintText,
            headerBuilder: headerBuilder,
            listItemBuilder: listItemBuilder,
            hintBuilder: (context, hint, enabled) => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: AppText(
                    hint,
                    size: 12.sp,
                    color: colorText ?? Colors.black,
                    maxLines: 1,
                  ),
                ),
              ],
            ),
            decoration: CustomDropdownDecoration(
              closedFillColor: Colors.transparent,
              closedBorderRadius: BorderRadius.circular(20.r), // تطبيق borderRadius هنا
              closedBorder: border, // تطبيق border هنا
              hintStyle: TextStyle(fontSize: 10.sp, color: AppColors.kPrimary),
              expandedSuffixIcon: Icon(
                Icons.keyboard_arrow_up,
                size: 25.r,
                color: iconColor ?? Colors.black,
              ),
              closedSuffixIcon: Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 25.r,
                color: iconColor ?? Colors.black,
              ),
            ),
            onChanged: onChanged,
          ),
          // إضافة الخط في الأسفل
          // Divider(
          //   thickness: 1.5,
          //   color: colorText ?? Colors.grey,
          // ),
        ],
      ),
    );
  }
}
