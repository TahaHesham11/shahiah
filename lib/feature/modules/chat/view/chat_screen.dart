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
  const ChatDetailsView({super.key, required this.userId, required this.userName, required this.familyId});

  @override
  State<ChatDetailsView> createState() => _ChatDetailsViewState();
}

class _ChatDetailsViewState extends State<ChatDetailsView> {
  final controller = TextEditingController();
  @override
  void initState() {
    ChatCubit.of(context).showShat('${widget.userId}');
    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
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
        if (state is ShowChatSuccessState) {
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
              onPressed: () => NamedNavigatorImpl.pop(),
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
                    scrollController: _scrollController,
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
                      itemCount: cubit.showChatModel?.data?.messages?.length,
                      itemBuilder: (context, index) {
                        final model = cubit.showChatModel?.data?.messages?[index];
                        return ChatUserItem(
                          message: model?.message ?? '',
                          senderId: model?.senderId.toString() ?? '',
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
