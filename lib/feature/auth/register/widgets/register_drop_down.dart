import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/consts/app_colors.dart';

class RegisterDropDown extends StatelessWidget {
  const RegisterDropDown({
    super.key,
    required this.hint,
    required this.value,
    required this.onChanged,
    required this.items,
  });
  final String hint;
  final String? value;
  final Function(String?) onChanged;
  final List<String> items;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black38),
        borderRadius: const BorderRadius.all(Radius.circular(14)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          iconSize: 24,
          elevation: 16,
          value: value,
          isExpanded: true,
          hint: Text(
            hint,
            style: TextStyle(fontSize: 16.sp, color: AppColors.textColor, fontWeight: FontWeight.w700),
          ),
          icon: const Icon(Icons.expand_more_rounded),
          style: TextStyle(fontSize: 18.sp, color: Colors.black, fontFamily: 'DiodrumArabic'),
          borderRadius: BorderRadius.circular(12.r),
          onChanged: (String? newValue) => onChanged(newValue),
          items: items.map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
        ),
      ),
    );
  }
}
