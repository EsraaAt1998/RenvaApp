import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/core/widgets/image.dart';
import 'package:renvo/features/MyOrder/OfferDetails/controller.dart';
import 'package:renvo/gen/assets.gen.dart';

double toPrecision(double value, int n) {
  double mod = pow(10.0, n).toDouble();
  return ((value * mod).round().toDouble() / mod);
}

class OfferDetailsPage extends StatelessWidget {
  const OfferDetailsPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OfferDetailsPageController());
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
        title: Text(tr(LocaleKeys.Offer_Details),
            style: Theme.of(context).textTheme.titleMedium),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                controller.offer.provider!.avatar.originalUrl.isNotEmpty
                    ? AppImage(
                        path: controller.offer.provider!.avatar.originalUrl,
                        type: ImageType.CachedNetwork,
                        height: 64,
                        width: 64,
                        decoration: const BoxDecoration(shape: BoxShape.circle),
                      )
                    : AppImage(
                        path: Assets.icons.profile.path,
                        type: ImageType.Asset,
                        height: 64,
                        width: 64,
                        decoration: const BoxDecoration(shape: BoxShape.circle),
                      ),
                SizedBox(
                  width: 10,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      controller.offer.provider!.name,
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 2),
                    (controller.offer.provider?.rate != null &&
                            controller.offer.provider!.rate! > 0)
                        ? RatingBarIndicator(
                            rating: controller.offer.provider!.rate!.toDouble(),
                            itemBuilder: (context, index) => Icon(
                              Icons.star,
                              color: StyleRepo.amber,
                            ),
                            itemCount: 5,
                            itemSize: 20.0,
                            direction: Axis.horizontal,
                          )
                        : SizedBox.shrink(),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      "${toPrecision(controller.offer.provider!.rate!, 2)}",
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall!
                          .copyWith(color: StyleRepo.yellow),
                    ),
                  ],
                ),
                SizedBox(
                  width: 25,
                ),
              ],
            ),
            SizedBox(height: 20),
            controller.offer.gallery.isNotEmpty
                ? Text(tr(LocaleKeys.Picture),
                    style: Theme.of(context).textTheme.labelLarge)
                : SizedBox.shrink(),
            controller.offer.gallery.isNotEmpty
                ? SizedBox(height: 10)
                : SizedBox.shrink(),
            Container(
              padding: EdgeInsets.all(5),
              width: double.infinity,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: controller.offer.gallery
                      .map((item) => Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: AppImage(
                                path: item['original_url'],
                                type: ImageType.CachedNetwork,
                                width: 80,
                                height: 80,
                                fit: BoxFit.cover,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                            ),
                          ))
                      .toList(),
                ),
              ),
            ),
            controller.offer.gallery.isNotEmpty
                ? SizedBox(height: 20)
                : SizedBox.shrink(),
            Text(tr(LocaleKeys.Description),
                style: Theme.of(context).textTheme.labelLarge),
            SizedBox(height: 10),
            Text(controller.offer.description,
                style: Theme.of(context).textTheme.bodyMedium),
            SizedBox(height: 20),
            Row(
              children: [
                Text(tr(LocaleKeys.price_range),
                    style: Theme.of(context).textTheme.labelLarge),
                SizedBox(width: 18),
                Text("${controller.offer.price} - SEK",
                    style: Theme.of(context)
                        .textTheme
                        .labelLarge!
                        .copyWith(color: StyleRepo.blue)),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Text(tr(LocaleKeys.Execution_Time),
                    style: Theme.of(context).textTheme.labelLarge),
                SizedBox(width: 18),
                Text("${controller.offer.time} - ${controller.offer.timeType}",
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .copyWith(color: StyleRepo.gray)),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 62),
          child: controller.isDelete
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    OutlinedButton(
                      style: Theme.of(context)
                          .outlinedButtonTheme
                          .style!
                          .copyWith(
                            fixedSize: MaterialStateProperty.all(
                              Size(MediaQuery.sizeOf(context).width * 0.42, 50),
                            ),
                          ),
                      onPressed: () {
                        controller.appBuilder.IsProvider.value == "true"
                            ? controller.DeleteOffer(controller.offer.id)
                            : controller.DeclineOffer(controller.offer.id);
                      },
                      child: controller.appBuilder.IsProvider.value == "true"
                          ? Text(tr(LocaleKeys.Delete))
                          : Text(tr(LocaleKeys.Decline)),
                    ),
                    const SizedBox(width: 10),
                    controller.appBuilder.IsProvider.value == "false"
                        ? ElevatedButton(
                            style: Theme.of(context)
                                .elevatedButtonTheme
                                .style!
                                .copyWith(
                                  fixedSize: MaterialStateProperty.all(
                                    Size(
                                        MediaQuery.sizeOf(context).width * 0.42,
                                        50),
                                  ),
                                ),
                            onPressed: () =>
                                controller.AcceptOffer(controller.offer.id),
                            child: Text(tr(LocaleKeys.Accept)),
                          )
                        : SizedBox.shrink(),
                  ],
                )
              : SizedBox.shrink()),
    );
  }
}
