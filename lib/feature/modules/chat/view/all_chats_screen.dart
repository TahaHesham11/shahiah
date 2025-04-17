import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/app_text.dart';
import '../../../../common/loader/app_loader.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/helpers/di/di.dart';
import '../../../../core/helpers/local/cache_helper.dart';
import '../../../../core/helpers/local/enum_init.dart';
import '../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import '../../../auth/login/login_imports.dart';
import '../cubit/chat_cubit.dart';
import '../widgets/chat_item.dart';
import 'chat_screen.dart';

class AllChatScreen extends StatefulWidget {
  const AllChatScreen({super.key});

  @override
  State<AllChatScreen> createState() => _AllChatScreenState();
}

class _AllChatScreenState extends State<AllChatScreen> {
  @override
  void initState() {
    super.initState();
    di<ChatCubit>().getAllChats();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.kPrimary,
        title: const AppText('المحادثات', color: AppColors.kWhite, weight: FontWeight.w400, size: 18),
      ),
      body: BlocBuilder<ChatCubit, ChatStates>(
        builder: (context, state) {
          final cubit = ChatCubit.of(context);
          if (state is GetAllChatsLoadingState) return const Center(child: AppLoader());
          if (cubit.allMessageResponse != null) {
            return ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: cubit.allMessageResponse?.data?.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () async {
                    bool isProvider = di<CacheHelper>().get(CachingKey.userType) == UserType.provider.name;
                    final model = cubit.allMessageResponse!.data![index];
                    if (isProvider == true) {
                      NamedNavigatorImpl.push(
                        BlocProvider.value(
                          value: cubit,
                          child: ChatDetailsView(
                            chatId: model.id!,
                            familyId: model.userId!.toString(),
                            userName: model.userName!,
                            onBack: () async => await cubit.getAllChats(),
                          ),
                        ),
                      );
                    } else {
                      NamedNavigatorImpl.push(
                        BlocProvider.value(
                          value: cubit,
                          child: ChatDetailsView(
                            chatId: cubit.allMessageResponse!.data![index].id!,
                            familyId: cubit.allMessageResponse!.data![index].familyId!.toString(),
                            userName: cubit.allMessageResponse!.data![index].familyName!,
                            onBack: () async => await cubit.getAllChats(),
                          ),
                        ),
                      );
                    }
                  },
                  child: AllChatCard(chatData: cubit.allMessageResponse?.data?[index], cubit: cubit),
                );
              },
            );
          } else {
            return Center(
              child: Text(
                'no_chats'.tr,
                style: TextStyle(fontSize: 16.sp, color: Colors.black),
              ),
            );
          }
        },
      ),
    );
  }
}
