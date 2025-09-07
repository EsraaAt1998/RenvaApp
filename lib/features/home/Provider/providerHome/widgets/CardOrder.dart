import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/routes/routes.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/core/models/OrderCustProv.dart';
import 'package:renvo/features/home/Provider/providerHome/controller.dart';
import 'package:renvo/gen/assets.gen.dart';

class CardOrder extends StatelessWidget {
  final OrderCustProvModel Order;
  const CardOrder({super.key, required this.Order});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomePageProviderController>();

    return InkWell(
      onTap: () {
        Get.toNamed(Pages.orderDetails.value,
            arguments: {'order': Order, 'isButtomn': true});
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 16),
        height: 170,
        width: 390,
        decoration: BoxDecoration(
          color: StyleRepo.softWhite,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: StyleRepo.lightGrey2),
        ),
        child: Row(
          children: [
            Assets.icons.lineBlue.svg(height: 170, width: 19),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Assets.icons.usergray.svg(width: 22, height: 22),
                      const SizedBox(width: 8),
                      Text(
                        Order.category.title,
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Assets.icons.location.svg(),
                      const SizedBox(width: 8),
                      Text(
                        (Order.address?.title?.isNotEmpty ?? false)
                            ? Order.address!.title!
                            : tr(LocaleKeys.damascus),
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium!
                            .copyWith(color: StyleRepo.gray),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Assets.icons.calender.svg(width: 22, height: 22),
                      const SizedBox(width: 10),
                      Text(
                        Order.date != null
                            ? DateFormat('yyyy-MM-dd').format(Order.date!)
                            : tr(LocaleKeys.no_date),
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium!
                            .copyWith(color: StyleRepo.gray),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Assets.icons.clock.svg(width: 22, height: 22),
                      const SizedBox(width: 8),
                      Text(
                        Order.startAt != null
                            ? controller.formatTime(Order.startAt!)
                            : '—',
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium!
                            .copyWith(color: StyleRepo.gray),
                      ),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
