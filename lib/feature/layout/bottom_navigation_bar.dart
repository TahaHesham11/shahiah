import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../common/app_text.dart';
import '../../core/consts/app_colors.dart';
import '../../core/helpers/extensions.dart';
import '../modules/chat/cubit/chat_cubit.dart';

class CustomNavBar extends StatelessWidget {
  final int index;
  final Function(int index) onTap;
  final bool isUser;

  const CustomNavBar({super.key, required this.index, required this.onTap, required this.isUser});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70.h,
      width: double.infinity,
      padding: const EdgeInsetsDirectional.only(start: 28, end: 28),
      margin: const EdgeInsets.only(left: 22, right: 22, bottom: 22),
      decoration: BoxDecoration(
        color: AppColors.kWhite,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.3), spreadRadius: 4, blurRadius: 5, offset: const Offset(0, 6)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _btnItem(
            index: 0,
            icon: AppImages.home,
            title: 'الرئيسية',
          ),
          _btnItem(
            index: 1,
            icon: isUser == true ? AppImages.fav : AppImages.productManagement,
            title: isUser == true ? 'المفضلات' : 'المنتجات',
          ),
          BlocBuilder<ChatCubit, ChatStates>(
            builder: (context, state) {
              final cubit = ChatCubit.of(context);
              int? unreadMsg = cubit.allMessageResponse?.totalUnreadMessages ?? 0;
              return Badge(
                isLabelVisible: unreadMsg > 0,
                label: AppText('$unreadMsg', color: AppColors.kWhite),
                alignment: AlignmentDirectional.topStart,
                child: _btnItem(
                  index: 2,
                  icon: AppImages.chatIcon,
                  title: '',
                ),
              );
            },
          ),
          _btnItem(
            index: 3,
            icon: isUser == true ? AppImages.profile : AppImages.commission,
            title: isUser == true ? 'الملف الشخصي' : 'العمولات',
          ),
          _btnItem(
            index: 4,
            icon: AppImages.more,
            title: 'المزيد',
          ),
        ],
      ),
    );
  }

  Widget _btnItem({required String icon, required int index, required String title}) {
    return GestureDetector(
      onTap: () => onTap(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: index == 2 ? 35 : 25.w,
            height: index == 2 ? 35 : 25.h,
            child: SvgPicture.asset(
              icon,
              width: index == 2 ? 35 : 25.w,
              height: index == 2 ? 35 : 25.h,
              colorFilter: index == 2
                  ? null
                  : ColorFilter.mode(
                      index == index ? AppColors.kPrimary : AppColors.kBlack,
                      BlendMode.srcIn,
                    ),
            ),
          ),
          AppText(
            title,
            maxLines: 2,
          ),
          if (index == 2) 8.sbH,
        ],
      ),
    );
  }
}
