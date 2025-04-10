import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../../core/consts/app_colors.dart';
import '../../../../../data/models/provider/global/question_provider_model.dart';
import '../cubit/question_cubit.dart';
import '../../../../widgets/my_text.dart';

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
          trailing: cubit.expandedIndex == index ? const Icon(Icons.minimize) : const Icon(Icons.add),
          title: MyText(
            text: questionData.question!,
            color: AppColors.kPrimary,
            fontSize: 16.sp,
          ),
        ),
        BlocBuilder(
          bloc: cubit,
          builder: (context, state) {
            return Visibility(
              visible: cubit.expandedIndex == index, // Check if the current index is expanded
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
