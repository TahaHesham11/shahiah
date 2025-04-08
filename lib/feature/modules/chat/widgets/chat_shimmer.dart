import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../common/loader/app_loader.dart';

class ChatShimmer extends StatelessWidget {
  const ChatShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: <Widget>[
            CustomShimmer(child: Container(decoration: const BoxDecoration(shape: BoxShape.circle), width: 24)),
            // CircleAvatar(
            //   radius: 24.r,
            //   backgroundImage: NetworkImage(avatar.toString()),
            // ),
            SizedBox(width: 8.w),
            CustomShimmer(
              child: Container(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                ),
                width: 24,
                height: 8,
              ),
            ),
          ],
        ),
        actions: <Widget>[
          CustomShimmer(
            child: Container(
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
              ),
              width: 24,
            ),
          ),
          // GestureDetector(
          //   onTap: () async => await AppLauncher.launchTel(phone),
          //   child: SvgPicture.asset(AppImages.phoneCallCircleSVG),
          // ),
          SizedBox(width: 16.w),
        ],
      ),
      body: const Center(
        child: AppLoader(),
      ),
    );
  }
}

class CustomShimmer extends StatelessWidget {
  final Widget child;

  const CustomShimmer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey,
      highlightColor: Colors.grey,
      child: child,
    );
  }
}
