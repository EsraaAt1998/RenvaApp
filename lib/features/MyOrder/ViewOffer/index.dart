import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/features/MyOrder/ViewOffer/widgets/CardOffer.dart';
import 'package:renvo/features/MyOrder/ViewOffer/controller.dart';
import 'package:renvo/gen/assets.gen.dart';

class OrderOffersPage extends StatelessWidget {
  const OrderOffersPage({super.key});
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OrderOffersPageController());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: StyleRepo.white,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Container(
            height: 30,
            width: 30,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              border: Border.all(color: StyleRepo.black),
            ),
            child: Center(
              child: Icon(Icons.arrow_back_ios_rounded,
                  size: 20, color: StyleRepo.black),
            ),
          ),
          iconSize: 24,
        ),
        title: Text(tr(LocaleKeys.View_offer),
            style: Theme.of(context).textTheme.titleMedium),
      ),
      body: Obx(() {
        if (controller.offers.value == null) {
          return Center(
              child: Text(
            tr(LocaleKeys.No_offers_found),
            style: Theme.of(context).textTheme.bodyLarge,
          ));
        }
        return ListView.separated(
          separatorBuilder: (_, __) => SizedBox(
            height: 10,
          ),
          itemCount: controller.offers.valueLength,
          itemBuilder: (context, index) {
            return CardOffer(
                orderOffer: controller.offers[index],
                isDelete: controller.isDelete);
          },
        );
      }),
    );
  }
}
