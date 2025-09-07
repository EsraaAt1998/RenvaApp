import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:renvo/core/config/StatusOrder.dart';
import 'package:renvo/core/config/app_builder.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/routes/routes.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/core/widgets/image.dart';
import 'package:renvo/core/models/OrderCustProv.dart';
import 'package:renvo/features/MyOrder/MyOrders/controller.dart';
import 'package:renvo/features/MyOrder/Rating/index.dart';
import 'package:renvo/gen/assets.gen.dart';
import 'PopUp.dart';

class OrderCard extends StatelessWidget {
  final StatusOrder cardtype;
  final OrderCustProvModel orderOffer;
  const OrderCard(
      {super.key, required this.cardtype, required this.orderOffer});

  @override
  Widget build(BuildContext context) {
    final Controller = Get.find<MyOrderPageController>();
    final appBuilder = Get.find<AppBuilder>();
    return Obx(
      () => Card(
        color: StyleRepo.lightGrey2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          children: [
            SizedBox(
              height: 37,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "${tr(LocaleKeys.ID)} ${orderOffer.id}",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  Text(
                    orderOffer.date != null
                        ? DateFormat('yyyy-MM-dd').format(orderOffer.date!)
                        : tr(LocaleKeys.no_date),
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                  Text(
                    orderOffer.startAt ?? tr(LocaleKeys.no_date),
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                  if (cardtype == StatusOrder.Complete ||
                      cardtype == StatusOrder.Cancelled)
                    TextButton(
                      onPressed: () {
                        appBuilder.IsProvider.value == "false"
                            ? Get.toNamed(Pages.orderDetails.value, arguments: {
                                'order': orderOffer,
                                'isButtomn': false
                              })
                            : Get.toNamed(Pages.OfferDetails.value, arguments: {
                                'orderId': orderOffer.id,
                                'offer': orderOffer.prov_offer,
                                'isDelete': false,
                              });
                      },
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Assets.icons.eye.svg(),
                          const SizedBox(width: 2),
                          Text(
                            tr(LocaleKeys.View),
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ],
                      ),
                    )
                  else if (((cardtype == StatusOrder.waiting ||
                              cardtype == StatusOrder.Underway) &&
                          appBuilder.IsProvider.value == "false") ||
                      (cardtype == StatusOrder.Underway &&
                          appBuilder.IsProvider.value == "true"))
                    Popup(
                      icon: Assets.icons.a3points.svg(),
                      orderOffer: orderOffer,
                    )
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.only(right: 6, left: 6, bottom: 6),
              decoration: BoxDecoration(
                color: StyleRepo.white,
                borderRadius: BorderRadius.circular(24),
              ),
              padding: const EdgeInsets.all(5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Assets.icons.iconorder.svg(),
                      SizedBox(
                        width: 15,
                      ),
                      Column(
                        children: [
                          Text(
                            Controller.appBuilder.IsProvider.value == "true"
                                ? orderOffer.customer.firstName +
                                    " " +
                                    orderOffer.customer.lastName
                                : orderOffer.mainCategory.title,
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                          const SizedBox(
                            height: 4,
                          ),
                          Text(
                            orderOffer.category.title,
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall!
                                .copyWith(color: StyleRepo.gray),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Divider(),
                  const SizedBox(
                    width: 12,
                  ),
                  Text(
                    orderOffer.description ?? '',
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  const Divider(),
                  Row(
                    children: [
                      const SizedBox(
                        width: 12,
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.location_pin,
                                  color: StyleRepo.darkGrey,
                                ),
                                Expanded(
                                  child: Text(
                                    orderOffer.address?.title ??
                                        tr(LocaleKeys.damascus),
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelLarge!
                                        .copyWith(color: StyleRepo.darkGrey),
                                  ),
                                ),
                              ],
                            ),
                            Divider(),
                            SizedBox(
                              height: 10,
                            ),
                            if (cardtype == StatusOrder.waiting)
                              IconButton(
                                onPressed: () {
                                  if (Controller.appBuilder.IsProvider.value ==
                                      "false") {
                                    Get.toNamed(Pages.viewOfferCust.value,
                                        arguments: {
                                          'orderId': orderOffer.id,
                                          'isDelete': true,
                                        });
                                  } else {
                                    Get.toNamed(Pages.OfferDetails.value,
                                        arguments: {
                                          'orderId': orderOffer.id,
                                          'offer': orderOffer.prov_offer,
                                          'isDelete': true,
                                        });
                                  }
                                },
                                icon: Text(
                                  Controller.appBuilder.IsProvider.value ==
                                          "true"
                                      ? tr(LocaleKeys.View_My_Offer)
                                      : tr(LocaleKeys.View),
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium!
                                      .copyWith(color: StyleRepo.blue),
                                ),
                              )
                            else if (cardtype == StatusOrder.Underway)
                              Controller.appBuilder.IsProvider.value == "false"
                                  ? Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(orderOffer.provider?.name ?? "",
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyLarge),
                                        SizedBox(width: 8),
                                        IconButton(
                                          onPressed: () {
                                            appBuilder.IsProvider.value ==
                                                    "true"
                                                ? Get.toNamed(
                                                    Pages.OfferDetails.value,
                                                    arguments: {
                                                        'orderId':
                                                            orderOffer.id,
                                                        'offer': orderOffer
                                                            .prov_offer,
                                                        'isDelete': false,
                                                      })
                                                : Get.toNamed(
                                                    Pages.viewOfferCust.value,
                                                    arguments: {
                                                        'orderId':
                                                            orderOffer.id,
                                                        'isDelete': false,
                                                      });
                                          },
                                          icon: Text(
                                            Controller.appBuilder.IsProvider
                                                        .value ==
                                                    "true"
                                                ? tr(LocaleKeys.View_My_Offer)
                                                : tr(LocaleKeys.View_offer),
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelMedium!
                                                .copyWith(
                                                  color: StyleRepo.blue,
                                                  decoration:
                                                      TextDecoration.underline,
                                                ),
                                          ),
                                        )
                                      ],
                                    )
                                  : Center(
                                      child: ElevatedButton(
                                        style: Theme.of(context)
                                            .elevatedButtonTheme
                                            .style!
                                            .copyWith(
                                              fixedSize:
                                                  MaterialStateProperty.all(
                                                      Size(200, 45)),
                                            ),
                                        onPressed: () =>
                                            Controller.EndOrder(orderOffer.id),
                                        child: Text(tr(LocaleKeys.Confirm)),
                                      ),
                                    )
                            else if (cardtype == StatusOrder.Complete)
                              Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        tr(LocaleKeys.Rating_Review),
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall!
                                            .copyWith(color: StyleRepo.black),
                                      ),
                                      SizedBox(width: 65),
                                      orderOffer.provider?.avatar.originalUrl
                                                  .isNotEmpty ==
                                              true
                                          ? AppImage(
                                              path: orderOffer
                                                  .provider!.avatar.originalUrl,
                                              type: ImageType.CachedNetwork,
                                              height: 24,
                                              width: 24,
                                              decoration: const BoxDecoration(
                                                  shape: BoxShape.circle),
                                            )
                                          : AppImage(
                                              path: Assets.icons.profile.path,
                                              type: ImageType.Asset,
                                              height: 24,
                                              width: 24,
                                              decoration: const BoxDecoration(
                                                  shape: BoxShape.circle),
                                            ),
                                      SizedBox(width: 10),
                                      Expanded(
                                        child: Text(
                                            orderOffer.provider?.name ?? "",
                                            maxLines: 1,
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelLarge!),
                                      )
                                    ],
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Controller.appBuilder.IsProvider.value ==
                                              "false"
                                          ? Row(
                                              children: [
                                                IconButton(
                                                  onPressed: () {
                                                    if (orderOffer.provider !=
                                                        null) {
                                                      Get.bottomSheet(
                                                        RatingBottomSheet(
                                                          provider: orderOffer
                                                              .provider!,
                                                          OrderId:
                                                              orderOffer.id,
                                                        ),
                                                        isScrollControlled:
                                                            true,
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius.vertical(
                                                                  top: Radius
                                                                      .circular(
                                                                          20)),
                                                        ),
                                                        backgroundColor:
                                                            StyleRepo.white,
                                                      );
                                                    } else {
                                                      Get.snackbar(
                                                          tr(LocaleKeys.Error),
                                                          tr(LocaleKeys
                                                              .Provider_info_missing));
                                                    }
                                                  },
                                                  icon: Text(
                                                    tr(LocaleKeys
                                                        .Top_to_rating),
                                                    maxLines: 1,
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .labelLarge!
                                                        .copyWith(
                                                          color:
                                                              StyleRepo.green,
                                                          decoration:
                                                              TextDecoration
                                                                  .underline,
                                                        ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 40,
                                                ),
                                                if (orderOffer.rate != null &&
                                                    orderOffer.rate! > 0) ...[
                                                  RatingBarIndicator(
                                                    rating: orderOffer.rate!,
                                                    itemBuilder:
                                                        (context, index) =>
                                                            Icon(
                                                      Icons.star,
                                                      color: Colors.amber,
                                                    ),
                                                    itemCount: 5,
                                                    itemSize: 20.0,
                                                    direction: Axis.horizontal,
                                                  ),
                                                ] else
                                                  Text(
                                                    tr(LocaleKeys.No_rating),
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .labelSmall!
                                                        .copyWith(
                                                          color: StyleRepo
                                                              .darkGrey,
                                                        ),
                                                  ),
                                              ],
                                            )
                                          : Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  (orderOffer.provider
                                                                  ?.reviews !=
                                                              null &&
                                                          orderOffer
                                                              .provider!
                                                              .reviews!
                                                              .isNotEmpty)
                                                      ? "${orderOffer.provider!.reviews!.first} "
                                                      : tr(
                                                          LocaleKeys.No_review),
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelMedium!
                                                      .copyWith(
                                                        color:
                                                            StyleRepo.darkGrey,
                                                      ),
                                                ),
                                                SizedBox(
                                                  width: 100,
                                                ),
                                                if (orderOffer.rate != null &&
                                                    orderOffer.rate! > 0) ...[
                                                  RatingBarIndicator(
                                                    rating: orderOffer.rate!,
                                                    itemBuilder:
                                                        (context, index) =>
                                                            Icon(
                                                      Icons.star,
                                                      color: Colors.amber,
                                                    ),
                                                    itemCount: 5,
                                                    itemSize: 20.0,
                                                    direction: Axis.horizontal,
                                                  ),
                                                ] else
                                                  Text(
                                                    tr(LocaleKeys.No_rating),
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .labelSmall!
                                                        .copyWith(
                                                          color: StyleRepo
                                                              .darkGrey,
                                                        ),
                                                  ),
                                              ],
                                            ),
                                    ],
                                  ),
                                ],
                              )
                            else if (cardtype == StatusOrder.Cancelled)
                              Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      Text(
                                        tr(LocaleKeys.Cancelesd_by),
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelMedium!
                                            .copyWith(color: StyleRepo.red),
                                      ),
                                      SizedBox(width: 10),
                                      Expanded(
                                        child: Text(
                                          orderOffer.cancelledBy ?? "",
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyLarge!
                                              .copyWith(
                                                color: StyleRepo.darkGrey,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 17,
                                  ),
                                  Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        Text(
                                          tr(LocaleKeys.Reason_of_cancelation),
                                          maxLines: 1,
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelSmall!
                                              .copyWith(
                                                color: StyleRepo.darkGrey,
                                              ),
                                        ),
                                        SizedBox(
                                          width: 10,
                                        ),
                                        Expanded(
                                          child: Text(
                                            orderOffer.cancelReason!.reasonText,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelSmall!
                                                .copyWith(color: StyleRepo.red),
                                          ),
                                        ),
                                      ])
                                ],
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
