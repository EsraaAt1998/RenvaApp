import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/routes/routes.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/core/widgets/image.dart';
import 'package:renvo/features/home/Provider/OrderDetails/controller.dart';
import 'package:renvo/gen/assets.gen.dart';

class OrderDetailsPage extends StatelessWidget {
  OrderDetailsPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OrderDetailsPageController());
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
              border: Border.all(color: StyleRepo.white),
            ),
            child: Center(
              child: Icon(Icons.arrow_back_ios_rounded,
                  size: 20, color: StyleRepo.white),
            ),
          ),
          iconSize: 24,
        ),
        title: Text(tr(LocaleKeys.order_details),
            style: Theme.of(context).textTheme.titleMedium),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(
            children: [
              ClipRRect(
                  borderRadius: BorderRadius.circular(25),
                  child: controller.Order.customer.avatar.originalUrl.isNotEmpty
                      ? AppImage(
                          path: controller.Order.customer.avatar.originalUrl
                              .toString(),
                          type: ImageType.Network,
                          fit: BoxFit.cover,
                          width: 50,
                          height: 50,
                        )
                      : AppImage(
                          path: Assets.icons.profile.path,
                          type: ImageType.Asset,
                          fit: BoxFit.cover,
                          width: 50,
                          height: 50,
                        )),
              SizedBox(width: 8),
              Text(
                controller.Order.customer.firstName +
                    " " +
                    controller.Order.customer.lastName,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
          SizedBox(height: 15),
          Text(tr(LocaleKeys.Picture),
              style: Theme.of(context).textTheme.labelLarge),
          SizedBox(height: 8),
          controller.Order.gallery.isNotEmpty
              ? Container(
                  padding: EdgeInsets.all(5),
                  width: double.infinity,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: controller.Order.gallery.map((item) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 13),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: AppImage(
                              path: item["original_url"].toString(),
                              type: ImageType.CachedNetwork,
                              fit: BoxFit.cover,
                              width: 80,
                              height: 80,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                )
              : Text(tr(LocaleKeys.no_picture),
                  style: Theme.of(context).textTheme.bodyMedium),
          SizedBox(height: 15),
          Text(tr(LocaleKeys.Description),
              style: Theme.of(context).textTheme.labelLarge),
          SizedBox(height: 8),
          Text(controller.Order.description!,
              style: Theme.of(context).textTheme.bodyMedium),
          SizedBox(height: 15),
          Text(tr(LocaleKeys.Date_Time),
              style: Theme.of(context).textTheme.labelLarge),
          SizedBox(height: 8),
          Row(
            children: [
              Assets.icons.calender.svg(width: 20, height: 20),
              SizedBox(width: 10),
              Text('${controller.Order.date}',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium!
                      .copyWith(color: StyleRepo.gray)),
            ],
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Assets.icons.clock.svg(width: 20, height: 20),
              SizedBox(width: 10),
              Text(
                  '${controller.Order.startAt} - ${controller.Order.endAt ?? "23:59:59"}',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium!
                      .copyWith(color: StyleRepo.gray)),
            ],
          ),
          SizedBox(height: 15),
          Row(
            children: [
              Text(tr(LocaleKeys.price_range),
                  style: Theme.of(context).textTheme.labelLarge),
              SizedBox(width: 18),
              Text(
                  "${controller.Order.minPrice} - ${controller.Order.maxPrice.ceil()} SEK",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge!
                      .copyWith(color: StyleRepo.blue)),
            ],
          ),
          SizedBox(height: 20),
        ]),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 62),
        child: Row(
          children: [
            controller.isButtomn == true
                ? Expanded(
                    child: ElevatedButton(
                    onPressed: () {
                      Get.toNamed(Pages.addOffer1page.value);
                    },
                    child: Text(tr(LocaleKeys.AddOffer)),
                  ))
                : SizedBox.shrink()
          ],
        ),
      ),
    );
  }
}
