import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/config/StatusOrder.dart';
import 'package:renvo/core/demo/constants/controllers_tags.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/services/pagination/pagination/options/list_view.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/core/models/OrderCustProv.dart';
import 'package:renvo/features/MyOrder/MyOrders/controller.dart';
import 'package:renvo/features/MyOrder/MyOrders/widgets/CardOrder.dart';
import 'package:renvo/features/MyOrder/MyOrders/widgets/SwipeableCard.dart';
import 'package:renvo/gen/assets.gen.dart';

class MyOrderPage extends StatelessWidget {
  const MyOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MyOrderPageController());

    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Text(
              tr(LocaleKeys.MyOrder),
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: TextFormField(
              decoration: InputDecoration(
                prefixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(width: 8),
                    Assets.icons.search.svg(),
                    SizedBox(width: 8),
                    Assets.icons.line.svg(),
                    SizedBox(width: 8),
                  ],
                ),
                hintText: "Bilar , mobler , boene, mobler",
                hintStyle: Theme.of(context)
                    .textTheme
                    .labelSmall!
                    .copyWith(color: StyleRepo.darkGrey),
              ),
            ),
          ),
          SizedBox(height: 12),
          TabBar(
            controller: controller.tabController,
            isScrollable: true,
            tabs: StatusOrder.values
                .map((status) => Tab(text: status.trValue))
                .toList(),
          ),
          SizedBox(height: 10),
          Expanded(
            child: TabBarView(
              controller: controller.tabController,
              children: [
                ListViewPagination.separated(
                  tag: ControllersTags.Order_pager_waiting,
                  fetchApi: controller.fetchDataWaiting,
                  fromJson: OrderCustProvModel.fromJson,
                  errorWidget: (error) => Text(error,
                      style: Theme.of(context).textTheme.titleMedium),
                  onControllerInit: (pagerController) =>
                      controller.pagerControllerwaiting = pagerController,
                  separatorBuilder: (_, __) => SizedBox(height: 10),
                  itemBuilder: (context, index, orderProvWait) {
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                      child: controller.appBuilder.IsProvider.value == "false"
                          ? SwipeableCard(
                              id: orderProvWait.id,
                              onDelete: () {},
                              child: OrderCard(
                                cardtype: StatusOrder.waiting,
                                orderOffer: orderProvWait,
                              ),
                            )
                          : OrderCard(
                              cardtype: StatusOrder.waiting,
                              orderOffer: orderProvWait,
                            ),
                    );
                  },
                ),
                ListViewPagination.separated(
                  tag: ControllersTags.Order_pager_processing,
                  fetchApi: controller.fetchDataProcessing,
                  fromJson: OrderCustProvModel.fromJson,
                  errorWidget: (error) => Text(error,
                      style: Theme.of(context).textTheme.titleMedium),
                  onControllerInit: (pagerController) =>
                      controller.pagerControllerProccesing = pagerController,
                  separatorBuilder: (_, __) => SizedBox(height: 10),
                  itemBuilder: (context, index, orderProvProcessing) {
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                      child: OrderCard(
                        cardtype: StatusOrder.Underway,
                        orderOffer: orderProvProcessing,
                      ),
                    );
                  },
                ),
                ListViewPagination.separated(
                  tag: ControllersTags.Order_pager_completed,
                  fetchApi: controller.fetchDataCompleted,
                  fromJson: OrderCustProvModel.fromJson,
                  errorWidget: (error) => Text(error,
                      style: Theme.of(context).textTheme.titleMedium),
                  onControllerInit: (pagerController) =>
                      controller.pagerControllerCompleted = pagerController,
                  separatorBuilder: (_, __) => SizedBox(height: 10),
                  itemBuilder: (context, index, orderProvComp) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 8),
                      child: OrderCard(
                        cardtype: StatusOrder.Complete,
                        orderOffer: orderProvComp,
                      ),
                    );
                  },
                ),
                ListViewPagination.separated(
                  tag: ControllersTags.Order_pager_cancelled,
                  fetchApi: controller.fetchDataCancelled,
                  fromJson: OrderCustProvModel.fromJson,
                  errorWidget: (error) => Text(error,
                      style: Theme.of(context).textTheme.titleMedium),
                  onControllerInit: (pagerController) =>
                      controller.pagerControllerCanceld = pagerController,
                  separatorBuilder: (_, __) => SizedBox(height: 10),
                  itemBuilder: (context, index, orderProvCancel) {
                    return Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                      child: OrderCard(
                        cardtype: StatusOrder.Cancelled,
                        orderOffer: orderProvCancel,
                      ),
                    );
                  },
                )
              ],
            ),
          ),
          SizedBox(
            height: 80,
          )
        ],
      ),
    );
  }
}
