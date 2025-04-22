import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../common/app_text.dart';
import '../../../../../../core/consts/app_colors.dart';
import '../../../../../../core/helpers/di/di.dart';
import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../../../core/models/home/families_details_model.dart';
import '../../../../chat/cubit/chat_cubit.dart';
import '../../../../chat/view/chat_screen.dart';
import '../../../cubit/home_cubit.dart';

class FamilyInfoWidget extends StatelessWidget {
  final FamiliesDetailsData? model;

  const FamilyInfoWidget({super.key, this.model});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        final cubit = HomeCubit.of(context);
        return Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            children: [
              Row(
                children: [
                  AppText(
                    model?.name ?? '',
                    weight: FontWeight.w400,
                    size: 16.sp,
                    color: AppColors.textColor2,
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: () => NamedNavigatorImpl.push(
                      BlocProvider(
                        create: (context) => di<ChatCubit>(),
                        child: ChatDetailsView(
                          chatId: model!.chatId!,
                          userName: model!.name!,
                          familyId: model!.id.toString(),
                        ),
                      ),
                    ),
                    child: Container(
                      decoration: const BoxDecoration(shape: BoxShape.circle),
                      padding: const EdgeInsets.all(4),
                      // child: Icon(
                      //   model?.isFavorite == true ? Icons.favorite : Icons.favorite_border,
                      //   color: Colors.white,
                      // ),
                      child: SvgPicture.asset(AppImages.chatIcon),
                    ),
                  ),
                  4.sbW,
                  InkWell(
                    onTap: () async => await cubit
                        .toggleFavoriteFamilies(model?.id.toString() ?? ''),
                    child: Container(
                      decoration: const BoxDecoration(
                          shape: BoxShape.circle, color: AppColors.kPrimary),
                      padding: EdgeInsets.all(4.r),
                      child: Icon(
                        model?.isFavorite == true
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              12.sbH,
              Container(
                padding: EdgeInsets.all(8.r),
                width: context.width,
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(101, 101, 101, 0.06),
                  borderRadius: BorderRadius.all(Radius.circular(14.r)),
                  border: Border.all(
                      color: Color.fromRGBO(101, 101, 101, 0.06), width: 1.w),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('نبذة عن الأسرة',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.red)),
                    5.sbH,
                    Text(model?.description ?? ''),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
