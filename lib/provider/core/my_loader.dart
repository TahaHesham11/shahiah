import 'dart:io' show Platform;

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shahiah/core/app_color.dart';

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
            ? CupertinoActivityIndicator(color: color ?? AppColor.myColor)
            : CircularProgressIndicator(color: color ?? AppColor.myColor),
      ),
    );
  }
}

class AppLoading extends StatelessWidget {
  const AppLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Platform.isIOS
          ? const CupertinoActivityIndicator()
          : const AppLoader(),
    );
  }
}
