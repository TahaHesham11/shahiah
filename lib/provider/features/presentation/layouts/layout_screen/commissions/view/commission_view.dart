import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../common/loader/app_loader.dart';
import '../../../../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../../../../core/helpers/translation/all_translation.dart';
import '../../../../widgets/custom_app_bar.dart';
import '../../../../widgets/custom_yellow_button.dart';
import '../../../more_view/send_commission/cubit/commission_cubit.dart';
import '../../../more_view/send_commission/send_commission_view.dart';
import '../components/commission_item.dart';

class CommissionView extends StatelessWidget {
  const CommissionView({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () {
        return CommissionCubit.of(context).getCommission();
      },
      child: Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Column(
              children: [
                CustomAppBar(
                  text: 'Commission'.tr,
                  isBack: true,
                ),
                Padding(
                  padding: EdgeInsets.only(top: 25.0.r),
                  child: CustomYellowButton(
                    text: 'Add commission'.tr,
                    onTap: () {
                      NamedNavigatorImpl.push(const SendCommissionView());
                    },
                  ),
                ),
                BlocBuilder<CommissionCubit, CommissionState>(
                  builder: (context, state) {
                    final cubit = CommissionCubit.of(context);

                    if (state is CommissionLoading) {
                      return const AppLoader();
                    } else if (state is CommissionFailed) {
                      return const Center(child: Text('Error'));
                    } else if (cubit.commissionAllModel != null &&
                        cubit.commissionAllModel!.data != null &&
                        cubit.commissionAllModel!.data!.data != null) {
                      return ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: cubit.commissionAllModel!.data!.data!.length,
                        itemBuilder: (context, index) {
                          return CommissionItem(
                            commission: cubit.commissionAllModel!.data!.data![index],
                          );
                        },
                      );
                    } else {
                      return Center(child: Text('No commissions found'.tr));
                    }
                  },
                )
              ],
            ),
          )),
    );
  }
}
