// ignore_for_file: no_leading_underscores_for_local_identifiers

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/app_text.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/helpers/local/user_preferences/user_preferences_helper.dart';
import '../../../../core/models/chat/message.dart';
import '../cubit/chat_cubit.dart';

class ChatUserItem extends StatelessWidget {
  final Message model;
  const ChatUserItem({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    bool _isMe = model.senderId.toString() != UserPreferencesHelper().getUserPreference()!.user!.id.toString();
    // log(model.senderId.toString(), name: 'senderId');
    // log(UserPreferencesHelper().getUserPreference()!.user!.id.toString(), name: 'user');
    return Padding(
      padding: EdgeInsets.all(8.r),
      child: Column(
        crossAxisAlignment: _isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(5.r),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.kPrimary),
              borderRadius: _isMe
                  ? BorderRadius.only(bottomLeft: _r20, topRight: _r20, bottomRight: _r20)
                  : BorderRadius.only(bottomRight: _r20, topLeft: _r20, bottomLeft: _r20),
              color: _isMe ? AppColors.kPrimary : Colors.white,
            ),
            child: Padding(
              padding: EdgeInsets.all(5.r),
              child: AppText(
                model.message ?? '',
                color: _isMe ? Colors.white : AppColors.kPrimary,
                maxLines: 100,
              ),
            ),
          ),
          AppText(ChatCubit.of(context).formatSmartDateTime(model.createdAt.toString())),
        ],
      ),
    );
  }

  Radius get _r20 => Radius.circular(20.r);
}
