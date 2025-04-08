import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/consts/app_colors.dart';

class ChatItem extends StatelessWidget {
  final String msg, from;

  const ChatItem({super.key, required this.msg, required this.from});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(
        end: from == 'driver' ? 80.sp : 0.sp,
        start: from == 'driver' ? 0.sp : 80.sp,
        bottom: 16.sp,
      ),
      child: Row(
        mainAxisAlignment: from == 'driver' ? MainAxisAlignment.start : MainAxisAlignment.end,
        children: [
          Container(
            padding: EdgeInsets.all(12.sp),
            decoration: BoxDecoration(
              color: from == 'driver' ? AppColors.kPrimary : AppColors.kWhite,
              borderRadius: BorderRadius.only(
                topLeft: from == 'driver' ? _radius20 : _radius0,
                topRight: from == 'driver' ? _radius0 : _radius20,
                bottomLeft: _radius20,
                bottomRight: _radius20,
              ),
            ),
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.7,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Text(
                msg,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: from == 'driver'
                    ? textStyle.copyWith(color: AppColors.kWhite)
                    : textStyle.copyWith(color: AppColors.textColor3),
              ),
            ),
          ),
          // if (from != 'driver') 4.w.wBox,
          // if (from != 'driver')
          //   CircleAvatar(
          //     radius: 24.r,
          //     backgroundImage: NetworkImage(userImg),
          //   ),
        ],
      ),
    );
  }
}

TextStyle get textStyle => const TextStyle();
Radius get _radius0 => const Radius.circular(0);
Radius get _radius20 => const Radius.circular(20);
