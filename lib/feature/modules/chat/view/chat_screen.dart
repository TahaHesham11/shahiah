import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/foundation.dart' as foundation;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/app_text.dart';
import '../../../../common/loader/app_loader.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/local/user_preferences/user_preferences_helper.dart';
import '../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import '../cubit/chat_cubit.dart';

class ChatDetailsView extends StatefulWidget {
  final int userId;
  final String userName, familyId;
  final VoidCallback? onBack;

  const ChatDetailsView({
    super.key,
    required this.userId,
    required this.userName,
    required this.familyId,
    this.onBack,
  });

  @override
  State<ChatDetailsView> createState() => _ChatDetailsViewState();
}

class _ChatDetailsViewState extends State<ChatDetailsView> {
  final _scrollController = ScrollController();
  bool _emojiShowing = false;

  @override
  void initState() {
    super.initState();
    final cubit = ChatCubit.of(context);
    cubit.showShat('${widget.userId}');
    cubit.connectChatChannel(widget.userId);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = ChatCubit.of(context);
    final myId = UserPreferencesHelper().getUserPreference()!.user!.id;

    return BlocConsumer<ChatCubit, ChatStates>(
      listener: (context, state) {
        if (state is SendMessageSuccessState) {
          _scrollToBottom();
        }
      },
      builder: (context, state) {
        return Scaffold(
          floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
          appBar: AppBar(
            backgroundColor: AppColors.kPrimary,
            title: AppText(widget.userName, color: Colors.white, size: 18, weight: FontWeight.w400),
            leading: IconButton(
              onPressed: () {
                widget.onBack?.call();
                NamedNavigatorImpl.pop();
              },
              icon: const Icon(Icons.arrow_back, color: Colors.white),
            ),
            actions: [
              IconButton(
                onPressed: () {
                  cubit.connectChatChannel(widget.userId);
                },
                icon: const Icon(Icons.connect_without_contact, color: Colors.white),
              ),
            ],
          ),
          bottomSheet: SizedBox(
            height: !_emojiShowing ? 80.h : 300.h,
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.r),
                  margin: EdgeInsets.only(bottom: 10.r, left: 10.r, right: 10.r),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40.r),
                    color: Colors.white,
                    boxShadow: [BoxShadow(color: AppColors.textColor4, blurRadius: 10.r)],
                  ),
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
                          decoration: InputDecoration(
                            hintText: 'New Message'.tr,
                            border: InputBorder.none,
                            hintStyle:
                                TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w400, color: AppColors.textColor4),
                          ),
                        ),
                      ),
                      5.sbW,
                      CircleAvatar(
                        backgroundColor: AppColors.kPrimary,
                        radius: 25.r,
                        child: IconButton(
                          icon: const Icon(Icons.send, color: Colors.white),
                          onPressed: () {
                            if (cubit.messageController.text.trim().isNotEmpty) {
                              cubit.sendMessage(widget.familyId, widget.userId.toString());
                            }
                          },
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
                      emojiViewConfig: EmojiViewConfig(
                        emojiSizeMax: 28 * (foundation.defaultTargetPlatform == TargetPlatform.iOS ? 1.3 : 1),
                      ),
                      categoryViewConfig: const CategoryViewConfig(
                        iconColor: AppColors.kSecondary,
                        iconColorSelected: AppColors.kPrimary,
                        indicatorColor: AppColors.kPrimary,
                      ),
                      bottomActionBarConfig: const BottomActionBarConfig(
                        backgroundColor: AppColors.kPrimary,
                        buttonColor: AppColors.kSecondary,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
          body: state is ShowChatLoadingState
              ? Center(child: AppLoader(padding: EdgeInsets.symmetric(vertical: context.height / 2 - 200)))
              : Padding(
                  padding: EdgeInsets.only(bottom: 100.h),
                  child: ListView.builder(
                    controller: _scrollController,
                    itemCount: cubit.message.length,
                    reverse: true,
                    itemBuilder: (context, index) {
                      final message = cubit.message[index];
                      final isMe = message.senderId == myId;
                      return Align(
                        alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 10.r, vertical: 6.r),
                          padding: EdgeInsets.all(10.r),
                          constraints: BoxConstraints(maxWidth: context.width * 0.7),
                          decoration: BoxDecoration(
                            color: isMe ? AppColors.kPrimary : Colors.white,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20.r),
                              topRight: Radius.circular(20.r),
                              bottomLeft: Radius.circular(isMe ? 20.r : 0),
                              bottomRight: Radius.circular(isMe ? 0 : 20.r),
                            ),
                            border: Border.all(color: AppColors.kPrimary),
                          ),
                          child: AppText(
                            message.message ?? '',
                            color: isMe ? Colors.white : AppColors.kPrimary,
                          ),
                        ),
                      );
                    },
                  ),
                ),
        );
      },
    );
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }
}
