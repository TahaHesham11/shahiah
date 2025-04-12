import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../common/app_text.dart';
import '../../../../../common/cached_network_image.dart';
import '../../../../../core/consts/app_colors.dart';
import '../../../../../core/consts/strings.dart';
import '../../../../../core/helpers/di/di.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/helpers/local/cache_helper.dart';
import '../../../../../core/helpers/local/enum_init.dart';
import '../../../../../core/models/chat/get_all_message_response.dart';
import '../../../auth/login/login_imports.dart';
import '../cubit/chat_cubit.dart';

class AllChatCard extends StatelessWidget {
  final GetAllMessage? chatData;
  final ChatCubit cubit;

  const AllChatCard({super.key, required this.chatData, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: 130.h,
      margin: EdgeInsets.symmetric(vertical: 6.r),
      decoration: const BoxDecoration(color: AppColors.kWhite),
      padding: EdgeInsets.symmetric(horizontal: 15.r),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 40.r,
                child: CachedImage(imageUrl: chatData?.thumbnail ?? AppStrings.placeHolderImg),
              ),
              Padding(
                padding: EdgeInsetsDirectional.only(start: 10.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      di<CacheHelper>().get(CachingKey.userType) == UserType.provider.name
                          ? chatData?.userName ?? ''
                          : chatData?.familyName ?? '',
                      color: AppColors.kBlack,
                      size: 16.sp,
                      weight: FontWeight.w600,
                    ),
                    Container(
                      constraints: BoxConstraints(maxWidth: context.width * 0.4),
                      child: AppText(
                        chatData?.lastMessage!.message ?? '',
                        color: AppColors.textColor3,
                        size: 11.sp,
                        maxLines: 2,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  AppText(
                    cubit.formatSmartDateTime(chatData?.lastMessage?.createdAt ?? '', true),
                    color: AppColors.kBlack,
                    size: 10.sp,
                    textAlign: TextAlign.end,
                  ),
                  12.sbH,
                  if ((chatData?.unreadMessagesCount ?? 0) >= 1)
                    Container(
                      width: 34.w,
                      height: 20.h,
                      decoration: BoxDecoration(color: AppColors.kPrimary, borderRadius: BorderRadius.circular(5.r)),
                      child: Center(
                        child: AppText(
                          chatData?.unreadMessagesCount.toString() ?? '',
                          color: AppColors.kWhite,
                        ),
                      ),
                    )
                ],
              )
            ],
          ),
          const Divider(color: AppColors.textColor3)
        ],
      ),
    );
  }
}
