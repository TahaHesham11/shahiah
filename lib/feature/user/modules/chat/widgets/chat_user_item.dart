import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../common/app_text.dart';
import '../../../../../core/consts/app_colors.dart';
import '../../../../../core/helpers/di/di.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/helpers/local/cache_helper.dart';
import '../../../../../core/helpers/local/enum_init.dart';
import '../../../../../core/helpers/local/user_preferences/user_preferences_helper.dart';
import '../../../../../core/models/chat/message.dart';
import '../../../auth/login/login_imports.dart';
import '../cubit/chat_cubit.dart';

class ChatUserItem extends StatelessWidget {
  final Message model;
  const ChatUserItem({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    String? currentUserId;
    if (di<CacheHelper>().get(CachingKey.userType) == UserType.provider.name) {
      currentUserId = UserPreferencesHelper().getUserPreference()?.provider?.id.toString();
    } else {
      currentUserId = UserPreferencesHelper().getUserPreference()?.user?.id.toString();
    }
    final isSenderMe = model.senderId.toString() != currentUserId;
    final messageText = model.message ?? '';
    final messageTime = ChatCubit.of(context).formatSmartDateTime(model.createdAt.toString());

    return Padding(
      padding: EdgeInsets.all(8.r),
      child: Column(
        crossAxisAlignment: isSenderMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(10.r),
            constraints: BoxConstraints(maxWidth: context.width - 100),
            decoration: BoxDecoration(
              color: isSenderMe ? AppColors.kPrimary : Colors.white,
              border: Border.all(color: AppColors.kPrimary),
              borderRadius: BorderRadius.only(
                topLeft: isSenderMe ? Radius.zero : _r20,
                topRight: isSenderMe ? _r20 : Radius.zero,
                bottomLeft: _r20,
                bottomRight: _r20,
              ),
            ),
            child: AppText(
              messageText,
              textAlign: TextAlign.start,
              color: isSenderMe ? Colors.white : AppColors.kPrimary,
              maxLines: 100,
            ),
          ),
          SizedBox(height: 4.h),
          AppText(messageTime, size: 10.sp, color: Colors.grey),
        ],
      ),
    );
  }

  Radius get _r20 => Radius.circular(20.r);
}
