import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/routes/routes.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/core/widgets/image.dart';
import 'package:renvo/core/models/OrderCustProv.dart';
import 'package:renvo/features/MyOrder/ViewOffer/controller.dart';
import 'package:renvo/gen/assets.gen.dart';

double toPrecision(double value, int n) {
  double mod = pow(10.0, n).toDouble();
  return ((value * mod).round().toDouble() / mod);
}

class CardOffer extends StatelessWidget {
  final provider_offer orderOffer;
  final bool isDelete;
  const CardOffer(
      {super.key, required this.orderOffer, required this.isDelete});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OrderOffersPageController());

    return Card(
        color: StyleRepo.lightGrey2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
        child: Stack(clipBehavior: Clip.none, children: [
          Container(
            margin: const EdgeInsets.fromLTRB(3, 16, 3, 2),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: StyleRepo.white,
            ),
            child: Padding(
              padding: EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const SizedBox(width: 80),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              orderOffer.provider!.name,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 5),
                            Row(children: [
                              (orderOffer.provider?.rate != null &&
                                      orderOffer.provider!.rate! > 0)
                                  ? RatingBarIndicator(
                                      rating:
                                          orderOffer.provider!.rate!.toDouble(),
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
                                "${toPrecision(orderOffer.provider!.rate!, 2)}",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall!
                                    .copyWith(color: StyleRepo.yellow),
                              ),
                            ]),
                            SizedBox(
                              height: 10,
                            ),
                            Text(
                              "${orderOffer.price} SEK",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(color: StyleRepo.blue),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.location_pin, color: StyleRepo.gray),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          orderOffer.provider!.address?.title.toString() ??
                              tr(LocaleKeys.NoAddress),
                          style: Theme.of(context)
                              .textTheme
                              .labelLarge
                              ?.copyWith(color: StyleRepo.gray),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      OutlinedButton(
                        style: Theme.of(context)
                            .outlinedButtonTheme
                            .style!
                            .copyWith(
                              fixedSize: MaterialStateProperty.all(
                                Size(MediaQuery.sizeOf(context).width * 0.35,
                                    50),
                              ),
                            ),
                        onPressed: () {
                          Get.toNamed(Pages.OfferDetails.value, arguments: {
                            'offer': orderOffer,
                            'isDelete': isDelete,
                          });
                        },
                        child: Text(tr(LocaleKeys.Details)),
                      ),
                      const SizedBox(width: 10),
                      isDelete
                          ? ElevatedButton(
                              style: Theme.of(context)
                                  .elevatedButtonTheme
                                  .style!
                                  .copyWith(
                                    fixedSize: MaterialStateProperty.all(
                                      Size(
                                          MediaQuery.sizeOf(context).width *
                                              0.35,
                                          50),
                                    ),
                                  ),
                              onPressed: () =>
                                  controller.AcceptOffer(orderOffer.id),
                              child: Text(tr(LocaleKeys.Accept)),
                            )
                          : SizedBox.shrink(),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 8,
            left: 25,
            child: Container(
              child: orderOffer.provider!.avatar.originalUrl.isNotEmpty
                  ? AppImage(
                      path: orderOffer.provider!.avatar.originalUrl,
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
            ),
          )
        ]));
  }
}
