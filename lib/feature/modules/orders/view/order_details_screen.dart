import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/translation/all_translation.dart';

import '../../../../common/app_text.dart';
import '../../../../common/loader/app_loader.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../cubit/orders_cubit.dart';

class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.kPrimary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.kWhite),
          onPressed: () => Navigator.pop(context),
        ),
        title: AppText('order_details'.tr(), size: 16, color: AppColors.kWhite, weight: FontWeight.w700),
      ),
      body: BlocBuilder<OrdersCubit, OrdersState>(
        builder: (context, state) {
          final cubit = OrdersCubit.of(context);
          final model = cubit.orderByIdModel?.data;
          if (state is GetOrderLoadingState) return const AppLoader();
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _containerData(Icons.title, 'order_title', '${model?.address?.title}'),
                _containerData(
                  Icons.calendar_today,
                  'Booking date',
                  '${model?.createdAt?.toDateFormat()}',
                ),
                const SizedBox(height: 20),
                // MapWidget(
                //   latLng: LatLng(
                //     double.parse(model?.address?.latitude ?? ''),
                //     double.parse(model?.address?.longitude ?? ''),
                //   ),
                // ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _containerData(IconData icon, String label, String data) {
    return Container(
      height: 50,
      width: NamedNavigatorImpl.context.width,
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.primaryColorLight,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Row(
            children: [
              Icon(icon),
              const SizedBox(width: 10),
              AppText(label.tr(), size: 16, color: AppColors.kBlack),
            ],
          ),
          const Spacer(),
          AppText(data, size: 16, color: AppColors.kBlack),
        ],
      ),
    );
  }
}
