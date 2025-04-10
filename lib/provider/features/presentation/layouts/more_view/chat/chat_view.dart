import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shahiah/features/presentation/layouts/more_view/chat/cubit/chat_cubit.dart';
import 'package:shahiah/features/presentation/widgets/custom_app_bar.dart';
import 'package:shahiah/translation/all_translation.dart';

import '../../../../../core/my_loader.dart';
import 'components/chat_item.dart';

class ChatView extends StatelessWidget {
  const ChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomAppBar(text: 'chats'.tr),
          BlocBuilder<ChatCubit, ChatState>(
            builder: (context, state) {
              final cubit = ChatCubit.get(context);
              return cubit.getAllChatsProviderModel != null
                  ? Expanded(
                      child: ListView.builder(
                        physics: const BouncingScrollPhysics(),
                        itemCount: cubit.getAllChatsProviderModel!.data!.length,
                        itemBuilder: (context, index) {
                          return ChatItem(
                            chatData: cubit.getAllChatsProviderModel!.data![index],
                            cubit: cubit,
                          );
                        },
                      ),
                    )
                  : const Center(child: AppLoader());
            },
          )
        ],
      ),
    );
  }
}
