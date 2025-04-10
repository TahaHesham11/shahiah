import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/consts/app_colors.dart';

class ClickButton extends StatelessWidget {
  final Widget child;
  final Color? splashColor;
  final double? radius;
  final EdgeInsetsGeometry? padding;
  final void Function() onTap;
  final OutlinedBorder? shape;
  const ClickButton(
      {super.key, required this.child, this.splashColor, this.radius, this.padding, required this.onTap, this.shape});

  @override
  Widget build(BuildContext context) {
    return TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(
            padding: padding ?? EdgeInsets.zero,
            foregroundColor: splashColor ?? AppColors.textColor,
            shape: shape ??
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(radius ?? 10.r),
                )),
        child: child);
  }
}
