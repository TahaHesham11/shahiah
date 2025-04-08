import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../common/alert_message.dart';
import '../../../../common/custom_text_field.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/helpers/di/di.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import '../cubit/add_message/add_message_cubit.dart';
import '../cubit/add_message/add_message_state.dart';
import '../cubit/get_chat/get_chat_cubit.dart';

class ChatTextField extends StatelessWidget {
  const ChatTextField({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = di<GetChatCubit>();
    return Form(
      key: cubit.formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            width: double.infinity,
            color: AppColors.kWhite,
            padding: EdgeInsets.symmetric(horizontal: 16.sp, vertical: 8.sp),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: CustomTextField(
                    controller: cubit.messageTextController,
                    borderRadius: 24,
                    hint: "${'send_message'.tr}...",
                    onSaved: (_) => _sendMsgTap(context, cubit.chatData.status),
                  ),
                ),
                SizedBox(width: 16.sp),
                BlocConsumer<AddMessageCubit, AddMessageState>(
                  listener: (BuildContext context, AddMessageState state) {
                    if (state is AddMessageSuccess) {
                      cubit.messageTextController.clear();
                    }
                  },
                  builder: (context, state) {
                    if (state is AddMessageLoading) {
                      return Container(
                        decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.kPrimary),
                        padding: const EdgeInsets.all(12),
                        child: SvgPicture.asset(AppImages.sendIcon),
                      );
                    }
                    return GestureDetector(
                      onTap: () => _sendMsgTap(context, cubit.chatData.status),
                      child: Container(
                        decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.kPrimary),
                        padding: const EdgeInsets.all(12),
                        child: SvgPicture.asset(AppImages.sendIcon),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _sendMsgTap(
    BuildContext context,
    /*OrderStatus? status*/
  ) {
    // if (status == OrderStatus.canceledTrip) {
    //   if (status == OrderStatus.endTrip) {
    //     FocusScope.of(context).unfocus();
    //     context.read<AddMessageCubit>().fAddMessage(
    //           AddMessageParams(
    //             message: di<GetChatCubit>().messageTextController.text,
    //             chatId: '${di<GetChatCubit>().chatData.id}',
    //             toId: '${di<GetChatCubit>().chatData.user!.user.id}',
    //           ),
    //         );
    //     di<GetChatCubit>().messageTextController.clear();
    //   }
    // }
    showToast('you_cant_send_message'.tr);
  }
}
