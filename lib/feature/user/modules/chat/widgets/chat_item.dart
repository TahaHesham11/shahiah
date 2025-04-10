import '../cubit/chat_cubit.dart';
import 'package:flutter/material.dart';
import '../../../../../common/app_text.dart';
import '../../../../../core/consts/app_colors.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../common/cached_network_image.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/models/chat/get_all_message_response.dart';


class AllChatCard extends StatelessWidget {
  final GetAllMessage? chatData;
  final ChatCubit cubit;

  const AllChatCard({super.key, required this.chatData, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130.h,
      decoration: const BoxDecoration(color: AppColors.kWhite),
      padding: EdgeInsets.all(15.r),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(radius: 40.r, child: CachedImage(imageUrl: chatData?.thumbnail)),
              Padding(
                padding: EdgeInsetsDirectional.only(start: 10.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(chatData?.family ?? '', color: AppColors.kBlack, size: 16.sp, weight: FontWeight.w600),
                    SizedBox(
                      width: context.width * 0.5,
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
                children: [
                  AppText(
                    cubit.formatSmartDateTime(chatData?.lastMessage?.createdAt ?? ''),
                    color: AppColors.kBlack,
                    size: 10.sp,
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
