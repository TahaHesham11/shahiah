import 'package:flutter/material.dart';

import '../../../../common/app_text.dart';
import '../../../../core/consts/app_colors.dart';

class HomeSearchScreen extends StatelessWidget {
  const HomeSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.kPrimary,
        title: const AppText('المفضلات', color: AppColors.kWhite, weight: FontWeight.w400, size: 18),
      ),
      body: Column(
        children: [],
      ),
    );
  }
}
