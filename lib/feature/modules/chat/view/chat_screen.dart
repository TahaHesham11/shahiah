import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/foundation.dart' as foundation;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/app_text.dart';
import '../../../../common/loader/app_loader.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import '../cubit/chat_cubit.dart';
import '../widgets/chat_user_item.dart';

class ChatDetailsView extends StatefulWidget {
  final int userId;
  final String userName, familyId;
  final VoidCallback? onBack;
  const ChatDetailsView({super.key, required this.userId, required this.userName, required this.familyId, this.onBack});

  @override
  State<ChatDetailsView> createState() => _ChatDetailsViewState();
}

class _ChatDetailsViewState extends State<ChatDetailsView> {
  final controller = TextEditingController();
  @override
  void initState() {
    final cubit = ChatCubit.of(context);
    cubit.showShat('${widget.userId}');
    cubit.connectChatChannel(widget.userId);
    super.initState();
  }

  final _scrollController = ScrollController();
  bool _emojiShowing = false;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ChatCubit, ChatStates>(
      listener: (context, state) {
        final cubit = ChatCubit.of(context);

        if (state is SendMessageSuccessState) {
          cubit.messageController.clear();
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        }
      },
      builder: (context, state) {
        final cubit = ChatCubit.of(context);
        return Scaffold(
          floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
          appBar: AppBar(
            backgroundColor: AppColors.kPrimary,
            centerTitle: false,
            title: AppText(widget.userName, color: AppColors.kWhite, weight: FontWeight.w400, size: 18),
            leading: IconButton(
              onPressed: () {
                widget.onBack?.call();
                NamedNavigatorImpl.pop();
              },
              icon: const Icon(Icons.arrow_back, color: AppColors.kWhite),
            ),
          ),
          bottomSheet: SizedBox(
            height: !_emojiShowing ? 80.h : 300.h,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  padding: EdgeInsetsDirectional.symmetric(horizontal: 10.r),
                  margin: EdgeInsetsDirectional.only(bottom: 10.r, start: 10.r, end: 10.r),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40.r),
                    boxShadow: [BoxShadow(color: AppColors.textColor4, blurRadius: 10.r)],
                    color: Colors.white,
                    border: Border.all(color: Colors.white),
                  ),
                  height: 70.h,
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => setState(() => _emojiShowing = !_emojiShowing),
                        icon: const Icon(Icons.emoji_emotions, color: AppColors.kPrimary),
                      ),
                      5.sbW,
                      Expanded(
                        child: TextFormField(
                          controller: cubit.messageController,
                          keyboardType: TextInputType.text,
                          decoration: InputDecoration(
                            hintText: 'New Message'.tr,
                            hintStyle: TextStyle(
                              color: AppColors.textColor4,
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w400,
                            ),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      5.sbW,
                      CircleAvatar(
                        radius: 25.r,
                        backgroundColor: AppColors.kPrimary,
                        child: IconButton(
                          icon: const Icon(Icons.send),
                          color: Colors.white,
                          onPressed: () => cubit.sendMessage(
                            widget.familyId.toString(),
                            widget.userId.toString(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Offstage(
                  offstage: !_emojiShowing,
                  child: EmojiPicker(
                    textEditingController: cubit.messageController,
                    config: Config(
                      height: 256,
                      checkPlatformCompatibility: true,
                      viewOrderConfig: const ViewOrderConfig(),
                      emojiViewConfig: EmojiViewConfig(
                        emojiSizeMax: 28 * (foundation.defaultTargetPlatform == TargetPlatform.iOS ? 1.3 : 1),
                      ),
                      skinToneConfig: const SkinToneConfig(),
                      categoryViewConfig: const CategoryViewConfig(
                        iconColor: AppColors.kSecondary,
                        // backgroundColor: AppColors.kPrimary,
                        indicatorColor: AppColors.kPrimary,
                        iconColorSelected: AppColors.kPrimary,
                      ),
                      bottomActionBarConfig: const BottomActionBarConfig(
                        backgroundColor: AppColors.kPrimary,
                        buttonColor: AppColors.kSecondary,
                      ),
                      searchViewConfig: const SearchViewConfig(),
                    ),
                  ),
                ),
              ],
            ),
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                if (state is ShowChatLoadingState)
                  Center(child: AppLoader(padding: EdgeInsets.symmetric(vertical: context.height / 2 - 200)))
                else
                  Padding(
                    padding: EdgeInsets.only(bottom: 100.r),
                    child: ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        controller: _scrollController,
                        // itemCount: cubit.showChatModel?.data?.messages?.length,
                        // itemBuilder: (context, index) {
                        //   final model = cubit.showChatModel?.data?.messages?[index];
                        //   final String senderId = model?.senderId.toString() ?? '';
                        //   final String message = model?.message ?? '';
                        //   return Padding(
                        //     padding: EdgeInsets.all(8.r),
                        //     child: Column(
                        //       crossAxisAlignment: senderId == isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                        //       children: [
                        //         Container(
                        //           padding: EdgeInsetsDirectional.all(5.r),
                        //           height: 70.h,
                        //           width: 250.w,
                        //           margin: senderId == isMe ? EdgeInsets.only(right: 10.r) : EdgeInsets.only(left: 10.r),
                        //           decoration: BoxDecoration(
                        //             border: Border.all(color: AppColors.kPrimary),
                        //             borderRadius: senderId == isMe
                        //                 ? BorderRadius.only(
                        //                     bottomRight: Radius.circular(40.r),
                        //                     topLeft: Radius.circular(20.r),
                        //                     bottomLeft: Radius.circular(20.r),
                        //                   )
                        //                 : BorderRadius.only(
                        //                     bottomLeft: Radius.circular(40.r),
                        //                     topRight: Radius.circular(20.r),
                        //                     bottomRight: Radius.circular(20.r),
                        //                   ),
                        //             color: senderId == isMe ? AppColors.kPrimary : Colors.white,
                        //           ),
                        //           child: Padding(
                        //             padding: EdgeInsetsDirectional.all(5.r),
                        //             child: AppText(message, color: senderId == isMe ? Colors.white : AppColors.kPrimary),
                        //           ),
                        //         ),
                        //
                        //         // Container(
                        //         //   margin: senderId=='User' ?  EdgeInsets.only(right: 200.r, top: 10.r, bottom: 10.r) : EdgeInsets.only(left: 200.r, top: 10.r, bottom: 10.r),
                        //         //   child: Text(
                        //         //     createdTime,
                        //         //     style: TextStyle(
                        //         //       fontSize: 12.sp,
                        //         //       fontWeight: FontWeight.w300,
                        //         //       color: const Color(0xff565656),
                        //         //     ),
                        //         //   ),
                        //         // ),
                        //       ],
                        //     ),
                        //   );
                        // },

                        ///
                        itemCount: cubit.message.length,
                        itemBuilder: (context, index) {
                          final model = cubit.message[index];
                          final String senderId = model.senderId.toString();
                          return Padding(
                            padding: EdgeInsets.all(8.r),
                            child: Column(
                              crossAxisAlignment: senderId == isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: EdgeInsets.all(5.r),
                                  width: 250.w,
                                  decoration: BoxDecoration(
                                    border: Border.all(color: AppColors.kPrimary),
                                    borderRadius: senderId == isMe
                                        ? BorderRadius.only(
                                            bottomRight: Radius.circular(40.r),
                                            topLeft: Radius.circular(20.r),
                                            bottomLeft: Radius.circular(20.r),
                                          )
                                        : BorderRadius.only(
                                            bottomLeft: Radius.circular(40.r),
                                            topRight: Radius.circular(20.r),
                                            bottomRight: Radius.circular(20.r),
                                          ),
                                    color: senderId == isMe ? AppColors.kPrimary : Colors.white,
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(5.r),
                                    child: AppText(model.message ?? '',
                                        color: senderId == isMe ? Colors.white : AppColors.kPrimary),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
