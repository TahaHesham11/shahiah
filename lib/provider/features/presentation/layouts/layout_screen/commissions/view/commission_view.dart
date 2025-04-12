import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../common/app_text.dart';
import '../../../../../../../common/btn/custom_button.dart';
import '../../../../../../../common/loader/app_loader.dart';
import '../../../../../../../core/consts/app_colors.dart';
import '../../../../../../../core/helpers/di/di.dart';
import '../../../../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../../../../core/helpers/translation/all_translation.dart';
import '../../../more_view/send_commission/cubit/commission_cubit.dart';
import '../../../more_view/send_commission/send_commission_view.dart';
import '../components/commission_item.dart';

class CommissionScreen extends StatelessWidget {
  const CommissionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: AppText('Commission'.tr, color: AppColors.kWhite, size: 18),
          backgroundColor: AppColors.kPrimary,
        ),
        body: BlocProvider(
          create: (context) => di<CommissionCubit>()..getCommission(),
          child: BlocBuilder<CommissionCubit, CommissionState>(
            builder: (context, state) {
              final cubit = CommissionCubit.of(context);
              if (state is CommissionLoading) return const Center(child: AppLoader());
              return RefreshIndicator(
                onRefresh: () => cubit.getCommission(),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 25.0.r),
                        child: CustomButton(
                          borderColor: AppColors.kSecondary,
                          color: AppColors.kSecondary,
                          radius: 8,
                          buttonText: 'Add commission'.tr,
                          onBtnTap: () => NamedNavigatorImpl.push(
                            BlocProvider.value(
                              value: cubit,
                              child: const SendCommissionView(),
                            ),
                          ),
                        ),
                      ),
                      BlocBuilder<CommissionCubit, CommissionState>(
                        builder: (context, state) {
                          final cubit = CommissionCubit.of(context);
                          final model = cubit.commissionAllModel?.data?.data;

                          if (state is CommissionFailed) return const Center(child: Text('Error'));

                          if (model != null) {
                            return ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: model.length,
                              itemBuilder: (context, i) {
                                return CommissionItem(commission: model[i]);
                              },
                            );
                          } else {
                            return Center(child: Text('No commissions found'.tr));
                          }
                        },
                      )
                    ],
                  ),
                ),
              );
            },
          ),
        ));
  }
}
