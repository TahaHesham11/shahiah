import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/translation/all_translation.dart';

import '../../../../common/app_text.dart';
import '../../../../common/loader/app_loader.dart';
import '../../../../core/helpers/extensions.dart';
import '../cubit/orders_cubit.dart';
import '../widgets/order_card.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late int _index;

  @override
  void initState() {
    super.initState();
    _index = 0;
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<OrdersCubit, OrdersState>(
        builder: (context, state) {
          final cubit = OrdersCubit.of(context);
          return Padding(
            padding: const EdgeInsets.only(left: 12, right: 12, top: 12, bottom: 112),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: TabBar(
                    controller: _tabController,
                    labelColor: Colors.black,
                    indicatorPadding: EdgeInsets.zero,
                    labelPadding: EdgeInsets.zero,
                    padding: EdgeInsets.zero,
                    indicatorSize: TabBarIndicatorSize.label,
                    physics: const BouncingScrollPhysics(),
                    unselectedLabelColor: Colors.grey,
                    dividerColor: Colors.transparent,
                    indicator: BoxDecoration(color: Colors.grey.shade200, shape: BoxShape.circle),
                    tabs: const [
                      Padding(padding: EdgeInsets.all(5), child: Tab(text: 'الكل')),
                      Padding(padding: EdgeInsets.all(5), child: Tab(text: 'الحالية')),
                      Padding(padding: EdgeInsets.all(5), child: Tab(text: 'المعلقة')),
                      Padding(padding: EdgeInsets.all(5), child: Tab(text: 'تم توصيلها')),
                      Padding(padding: EdgeInsets.all(5), child: Tab(text: 'الملغاه')),
                    ],
                    onTap: (index) {
                      _index = index;
                      switch (index) {
                        case 0:
                          cubit.getAllOrders();
                          break;
                        case 1:
                          cubit.getAllOrders(OrderStatus.withDelivery);
                          break;
                        case 2:
                          cubit.getAllOrders(OrderStatus.pending);
                          break;
                        case 3:
                          cubit.getAllOrders(OrderStatus.completed);
                          break;
                        case 4:
                          cubit.getAllOrders(OrderStatus.cancelled);
                          break;
                      }
                    },
                  ),
                ),
                12.sbH,
                if (state is GetAllOrdersLoadingState)
                  const Expanded(child: AppLoader())
                else
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: List.generate(
                        _tabController.length,
                        (index) {
                          final orders = cubit.orderModel?.data;
                          if (orders?.isEmpty ?? true) return Center(child: AppText('No Orders'.tr()));
                          return ListView.builder(
                            itemCount: orders?.length,
                            itemBuilder: (_, i) => OrderCard(orders: orders?[i], tabIndex: _index),
                          );
                        },
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
