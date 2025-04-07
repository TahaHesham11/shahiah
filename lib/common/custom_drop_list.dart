import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/consts/app_colors.dart';
import 'app_text.dart';

class CustomDropList extends StatefulWidget {
  final Function(DropListModel) onChanged;
  final String? headLabel;
  final String? hintText;
  final List<DropListModel>? list;
  final DropListModel? initialValue;
  final String? Function(dynamic)? validation;
  final bool? isReadOnly;
  final TextStyle? labelStyle, hintStyle;
  final EdgeInsets? padding;
  final Color? iconColor;
  final double? height;

  const CustomDropList({
    super.key,
    required this.onChanged,
    this.list,
    this.initialValue,
    this.headLabel,
    this.validation,
    this.hintText,
    this.isReadOnly = false,
    this.labelStyle,
    this.padding,
    this.hintStyle,
    this.iconColor,
    this.height,
  });

  @override
  State<CustomDropList> createState() => _CustomDropListState();
}

/// This is the private State class that goes with CustomDropList.
class _CustomDropListState extends State<CustomDropList> {
  late DropListModel dropdownValue = DropListModel(id: 0, name: 'Select One');

  @override
  void initState() {
    dropdownValue = widget.initialValue ?? DropListModel(id: 0, name: 'Select One');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: widget.padding ?? EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.headLabel != null)
            AppText(
              widget.headLabel ?? '',
              style: widget.labelStyle,
              color: AppColors.kBlack,
              size: 14.sp,
              weight: FontWeight.w400,
            ),
          if (widget.headLabel != null) SizedBox(height: 4.h),
          Container(
            height: widget.height ?? 56,
            // decoration: BoxDecoration(
            //   borderRadius: BorderRadius.circular(10.0),
            //   color: AppColors.kWhite,
            //   border: Border.all(color: AppColors.HINT.withOpacity(0.45)),
            // ),
            alignment: Alignment.center,
            child: DropdownButtonFormField<DropListModel>(
              icon: Icon(Icons.arrow_drop_down, color: widget.iconColor ?? AppColors.kPrimary),
              value: widget.initialValue != null
                  ? (() {
                      // widget.list?.firstWhere((element) => element.id == widget.initialValue?.id);
                      for (var element in widget.list!) {
                        if (element.id == widget.initialValue?.id) {
                          return element;
                        }
                      }
                    }())
                  : null,
              isExpanded: true,
              onChanged: widget.isReadOnly == false
                  ? (DropListModel? newValue) {
                      FocusScope.of(context).requestFocus(FocusNode());
                      setState(() {
                        dropdownValue = newValue!;
                      });
                      widget.onChanged(dropdownValue);
                    }
                  : null,
              validator: widget.validation,
              decoration: InputDecoration(
                isDense: true,
                hintText: widget.hintText,
                // contentPadding: EdgeInsets.symmetric(vertical: 15.h),
                hintStyle: widget.hintStyle ??
                    TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textColor.withOpacity(0.45),
                    ),
                filled: true,
                focusedBorder: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(14))),
                border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(14))),
                disabledBorder: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(14))),
                enabledBorder: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(14))),
                focusedErrorBorder: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(14))),
                errorBorder: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(14))),
              ),
              items: widget.list?.map((DropListModel value) {
                return DropdownMenuItem<DropListModel>(
                  value: value,
                  child: AppText(
                    value.name ?? '',
                    textAlign: TextAlign.center,
                    style: widget.hintStyle ?? TextStyle(fontSize: 14.sp, color: Colors.black),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class DropListModel {
  final int? id, value;
  final String? name;

  DropListModel({this.id, this.name, this.value});

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'value': value};
  }
}
