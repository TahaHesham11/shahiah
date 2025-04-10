import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/features/data/models/provider/global/question_provider_model.dart';
import 'package:shahiah/features/presentation/layouts/more_view/question/cubit/question_cubit.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';

class QuestionItem extends StatelessWidget {
  final QuestionCubit cubit;
  final void Function()? onTap;
  final int index;
  final QuestionData questionData;

  const QuestionItem({
    super.key,
    required this.index,
    required this.cubit,
    required this.onTap,
    required this.questionData,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          onTap: () {
            cubit.changeButton(index); // Pass the index to the cubit
          },
          trailing: cubit.expandedIndex == index
              ? const Icon(Icons.minimize)
              : const Icon(Icons.add),
          title: MyText(
            text: questionData.question!,
            color: AppColor.myColor,
            fontSize: 16.sp,
          ),
        ),
        BlocBuilder(
          bloc: cubit,
          builder: (context, state) {
            return Visibility(
              visible: cubit.expandedIndex ==
                  index, // Check if the current index is expanded
              child: Container(
                height: 100,
                color: Colors.grey[200],
                child: Center(
                    child: MyText(
                  text: questionData.answer!,
                  fontSize: 12.sp,
                  textAlign: TextAlign.center,
                )),
              ),
            );
          },
        ),
      ],
    );
  }
}
