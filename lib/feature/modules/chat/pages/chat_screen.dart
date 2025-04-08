import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../common/loader/app_loader.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/helpers/di/di.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import '../cubit/get_chat/get_chat_cubit.dart';
import '../cubit/get_chat/get_chat_state.dart';
import '../domain/entities/chat.dart';
import '../widgets/chat_app_bar.dart';
import '../widgets/chat_shimmer.dart';
import '../widgets/chat_text_field.dart';
import 'chat_item.dart';

class ChatScreen extends StatefulWidget {
  final int chatId;

  const ChatScreen({super.key, required this.chatId});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();

    Future.microtask(() => di<GetChatCubit>().fGetChat(id: widget.chatId.toString(), ifFirst: true)).whenComplete(() {
      _scrollController.addListener(() {
        if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
          di<GetChatCubit>().fGetChat(id: '${widget.chatId}');
        }
      });
      di<GetChatCubit>().connectChatChannel(
        di<GetChatCubit>().chatData.id ?? 0,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetChatCubit, GetChatState>(
      builder: (context, state) {
        if (state is GetChatSuccess) {
          final chatModel = di<GetChatCubit>().chatData.user!.user;
          return Scaffold(
            appBar: ChatAppBar(
              avatar: chatModel.avatar.toString(),
              name: chatModel.name.toString(),
              phone: chatModel.mobile.toString(),
              // status: di<GetChatCubit>().chatData.status!,
            ),
            body: Column(
              children: <Widget>[
                Container(
                  height: 60,
                  padding: EdgeInsets.all(16.sp),
                  color: AppColors.kWhite,
                  child: Row(
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Text(
                            "${'order_number'.tr} :",
                            // style: TextStyles.textViewRegular16(),
                          ),
                          SizedBox(width: 6.sp),
                          Text(
                            '${widget.chatId.toString()} #',
                            // style: TextStyles.textViewBold15(),
                          ),
                        ],
                      ),
                      SizedBox(width: 35.sp),
                      Row(
                        children: <Widget>[
                          Text(
                            "${'created_at'.tr} :",
                            // style: TextStyles.textViewRegular16(),
                          ),
                          SizedBox(width: 6.sp),
                          Text(
                            DateFormat('yyyy-MM-dd').format(di<GetChatCubit>().chatData.user!.user.info.createdAt),
                            style: textStyle,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: BlocBuilder<GetChatCubit, GetChatState>(
                    builder: (context, state) {
                      if (state is GetChatLoading) return const AppLoader();

                      final List<Message> chatData = context.watch<GetChatCubit>().message;
                      return Padding(
                        padding: EdgeInsets.all(24.sp),
                        child: ListView.builder(
                          itemCount: chatData.length,
                          controller: _scrollController,
                          reverse: true,
                          itemBuilder: (context, index) {
                            if (chatData.length == index) {
                              if (state is GetChatLoadingMoreState) {
                                return const AppLoader();
                              } else {
                                return const SizedBox();
                              }
                            }
                            return chatData[index].message == null
                                ? const SizedBox.shrink()
                                : ChatItem(
                                    msg: chatData[index].message!,
                                    from: chatData[index].fromType!,
                                    // userImg: chatModel.avatar,
                                  );
                          },
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 50.h),
              ],
            ),
            floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
            floatingActionButton: const ChatTextField(),
          );
        }
        return const ChatShimmer();
      },
    );
  }
}
