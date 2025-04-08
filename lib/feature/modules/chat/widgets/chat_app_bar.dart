import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String avatar, name, phone;
  const ChatAppBar({
    super.key,
    required this.avatar,
    required this.name,
    required this.phone,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Row(
        children: <Widget>[
          CircleAvatar(radius: 24.r, backgroundImage: NetworkImage(avatar.toString())),
          SizedBox(width: 8.w),
          Text(name.toString()),
        ],
      ),
      // actions: const <Widget>[
      // if (status == OrderStatus.canceledTrip) ...[
      //   if (status == OrderStatus.endTrip) ...[
      //     GestureDetector(
      //       onTap: () async => await AppLauncher.launchTel(phone),
      //       child: SvgPicture.asset(AppImages.phoneCallCircleSVG),
      //     ),
      //     SizedBox(width: 16.w),
      //   ],
      // ]
      // ],
    );
  }

  @override
  Size get preferredSize => AppBar().preferredSize;
}
