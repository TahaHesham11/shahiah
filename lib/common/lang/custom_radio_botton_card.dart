import 'package:flutter/material.dart';

import '../../common/app_text.dart';
import '../../core/consts/app_colors.dart';
import '../../core/helpers/extensions.dart';

class CustomRadioButtonCard extends StatelessWidget {
  final VoidCallback? onTap;
  final String? title;
  final String? icon;
  final Color? iconColor;
  final bool isSelect;

  const CustomRadioButtonCard({
    super.key,
    this.onTap,
    this.title,
    required this.isSelect,
    this.icon,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 44,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white, //isSelect ? AppColors.kPrimary : AppColors.newTextColor,
          border: Border.all(width: 1, color: isSelect ? AppColors.kPrimary : AppColors.textColor),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Image.asset(
                'assets/images/$icon.png',
                height: 24,
                width: 24,
                fit: BoxFit.contain,
                color: iconColor,
                errorBuilder: (_, e, s) => const Icon(Icons.error),
              ),
              18.sbW,
            ],
            AppText(
              '$title',
              size: 12,
              weight: FontWeight.w400,
              color: isSelect ? AppColors.kPrimary : AppColors.textColor,
            ),
            const Spacer(),
            CustomRadioButton(
              check: isSelect,
              unCheckedWidget: Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100), border: Border.all(color: AppColors.textColor, width: 1)),
              ),
              checkedWidget: Container(
                padding: const EdgeInsets.all(3),
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100), border: Border.all(color: AppColors.textColor, width: 1)),
                child: Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: AppColors.kPrimary,
                      border: Border.all(color: AppColors.textColor, width: 1)),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class CustomRadioButton extends StatefulWidget {
  final Widget? checkedWidget, unCheckedWidget;
  final void Function(bool)? onChange;
  final bool check;

  const CustomRadioButton({super.key, required this.check, this.checkedWidget, this.unCheckedWidget, this.onChange});
  @override
  State<CustomRadioButton> createState() => _CustomRadioButtonState();
}

class _CustomRadioButtonState extends State<CustomRadioButton> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: () {
          if (widget.onChange != null) widget.onChange!(widget.check);
        },
        child: widget.check ? widget.checkedWidget : widget.unCheckedWidget);
  }
}
