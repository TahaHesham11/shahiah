import 'dart:io' show Platform;

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/consts/app_colors.dart';

class AppLoader extends StatelessWidget {
  final Color? color;
  final EdgeInsets? padding;

  const AppLoader({super.key, this.color, this.padding});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.zero,
      child: Center(
        child: Platform.isIOS == true
            ? CupertinoActivityIndicator(color: color ?? AppColors.kPrimary)
            : CircularProgressIndicator(color: color ?? AppColors.kPrimary),
      ),
    );
  }
}
