import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../core/helpers/translation/all_translation.dart';

import '../core/consts/app_colors.dart';
import '../core/consts/strings.dart';
import 'app_text.dart';

class PasswordTextField extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final String? labelText;
  final bool isFirst;

  final String? Function(String?)? validator;
  final TextInputAction? textInputAction;
  final Function(String value)? onSubmitted;

  const PasswordTextField({
    super.key,
    required this.controller,
    required this.focusNode,
    this.labelText,
    this.validator,
    this.textInputAction,
    this.onSubmitted,
    required this.isFirst,
  });

  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  bool passwordVisibility = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      key: widget.key,
      controller: widget.controller,
      focusNode: widget.focusNode,
      onTapOutside: (_) => FocusScope.of(context).unfocus(),
      textAlignVertical: TextAlignVertical.center,
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w400, color: AppColors.kBlack),
      autovalidateMode: widget.isFirst ? AutovalidateMode.disabled : AutovalidateMode.onUserInteraction,
      keyboardType: TextInputType.visiblePassword,
      obscureText: passwordVisibility,
      textInputAction: widget.textInputAction ?? TextInputAction.done,
      validator: widget.validator ??
          (value) {
            if (value == null || value.isEmpty) {
              return 'Enter Password'.tr();
            } else if (value.length < 8) {
              return 'Password Must Be At least 8 chars. or numbers'.tr();
            }
            return null;
          },
      autofillHints: const [
        AutofillHints.password,
      ],
      decoration: FormInputDecoration(
        errorStyle: const TextStyle(fontFamily: AppStrings.font),
        label: AppText(
          widget.labelText ?? 'Password'.tr(),
          size: 16.sp,
          color: AppColors.grey,
          weight: FontWeight.w400,
        ),
        suffixIcon: IconButton(
          icon: Icon(
            passwordVisibility ? Icons.visibility_off : Icons.visibility,
            size: 16,
            color: AppColors.grey,
          ),
          onPressed: () => setState(() {
            passwordVisibility = !passwordVisibility;
          }),
        ),
      ),
      onFieldSubmitted: widget.onSubmitted,
    );
  }

  @override
  void dispose() {
    widget.controller.dispose();
    super.dispose();
  }
}

class FormInputDecoration = InputDecoration with _FormInputDecoration;

mixin _FormInputDecoration on InputDecoration {
  @override
  bool get filled => false;

  @override
  EdgeInsetsGeometry get contentPadding {
    return const EdgeInsets.symmetric(
      horizontal: 8,
      vertical: 6,
    );
  }

  @override
  TextStyle get hintStyle => TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w400,
        color: AppColors.grey,
        fontFamily: AppStrings.font,
      );

  @override
  TextStyle get errorStyle => TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w400,
        height: null,
        fontFamily: AppStrings.font,
        color: AppColors.kRed,
      );

  @override
  TextStyle get labelStyle => TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w400,
        fontFamily: AppStrings.font,
        color: AppColors.grey,
      );

  @override
  int? get errorMaxLines => super.errorMaxLines ?? 6;

  @override
  InputBorder get border => UnderlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(
          color: AppColors.grey,
        ),
      );

  @override
  InputBorder get enabledBorder => UnderlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(
          color: AppColors.grey,
        ),
      );

  @override
  InputBorder get focusedBorder => UnderlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(
          color: AppColors.kPrimary,
        ),
      );
}
