import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/translation/all_translation.dart';

import '../../../../common/app_text.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../core/models/orders_model/order_model.dart';
import '../cubit/orders_cubit.dart';
import '../view/order_details_screen.dart';

class OrderCard extends StatelessWidget {
  final OrdersData? orders;
  final int tabIndex;

  const OrderCard({super.key, required this.orders, required this.tabIndex});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrdersCubit, OrdersState>(
      builder: (context, state) {
        final cubit = OrdersCubit.of(context);
        return GestureDetector(
          onTap: () {
            cubit.getOrderById(orders?.id.toString() ?? '');
            NamedNavigatorImpl.push(const OrderDetailsScreen());
          },
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
              side: BorderSide(color: orderStatusColor(orders!.status!), width: 1.5),
            ),
            margin: const EdgeInsets.all(10),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  12.sbH,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppText(
                        '${'order title'.tr()}${orders?.id}',
                        size: 10,
                        weight: FontWeight.w500,
                        color: const Color(0xff565656),
                      ),
                      if (orders?.status == 'pending' || orders?.status == 'processing')
                        IconButton(
                          icon: const Icon(Icons.close, color: Colors.grey),
                          padding: EdgeInsets.zero,
                          onPressed: () async {
                            await cubit.acceptRejectOrder(orders!.id.toString(), false);
                          },
                        ),
                    ],
                  ),
                  AppText(
                    '${'order details'.tr()}${orders?.id}',
                    size: 10,
                    weight: FontWeight.w500,
                    color: const Color(0xff565656),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppText(
                        '${'delivery time'.tr()}${orders?.id}',
                        size: 10,
                        weight: FontWeight.w500,
                        color: const Color(0xff565656),
                      ),
                      if (tabIndex == 0)
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: orderStatusColor(orders!.status!),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          child: AppText(
                            '${'orders'.tr()} ${orders?.status?.tr()}',
                            size: 10,
                            weight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                    ],
                  ),
                  12.sbH,
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
