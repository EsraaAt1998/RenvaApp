import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:renvo/core/config/app_builder.dart';
import 'package:renvo/core/demo/constants/controllers_tags.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/services/pagination/pagination/options/list_view.dart';
import 'package:renvo/core/services/state_management/state_management/widgets/obs_widget.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/core/widgets/image.dart';
import 'package:renvo/core/models/OrderCustProv.dart';
import 'package:renvo/features/home/Provider/providerHome/controller.dart';
import 'package:renvo/features/home/Provider/providerHome/widgets/CardOrder.dart';
import 'package:renvo/gen/assets.gen.dart';

double toPrecision(double value, int n) {
  double mod = pow(10.0, n).toDouble();
  return ((value * mod).round().toDouble() / mod);
}

class HomePageProvider extends StatelessWidget {
  const HomePageProvider({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomePageProviderController());
    final appBuilder = Get.find<AppBuilder>();
    return Container(
      color: StyleRepo.whiteblue,
      child: Stack(
        children: [
          Positioned(
            top: 0,
            right: 0,
            left: 0,
            child: Assets.icons.homeProviderPng.image(),
          ),
          Positioned(
            top: 50,
            right: 15,
            left: 15,
            child: Column(
              children: [
                Row(
                  children: [
                    Assets.icons.renvo.svg(height: 21, width: 85),
                    Spacer(),
                    Assets.icons.search.svg(color: StyleRepo.white),
                    SizedBox(
                      width: 26,
                    ),
                    Assets.icons.alarm.svg()
                  ],
                ),
                SizedBox(
                  height: 18,
                ),
                ObsVariableBuilder(
                  obs: controller.Profile,
                  builder: (context, Profile) {
                    return Row(
                      children: [
                        Profile.avatar.originalUrl.isNotEmpty
                            ? AppImage(
                                path: Profile.provider!.avatar.originalUrl
                                    .toString(),
                                type: ImageType.CachedNetwork,
                                height: 52,
                                width: 52,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                ),
                              )
                            : AppImage(
                                path: Assets.icons.profile.path,
                                type: ImageType.Asset,
                                height: 75,
                                width: 75,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                ),
                              ),
                        SizedBox(
                          width: 30,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              appBuilder.IsProvider == "true"
                                  ? Profile.provider!.name
                                  : Profile.firstName + " " + Profile.lastName,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall!
                                  .copyWith(color: StyleRepo.white),
                            ),
                            Row(
                              children: [
                                Text(
                                  Profile.provider!.categories!.first.title,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall!
                                      .copyWith(color: StyleRepo.white),
                                ),
                                SizedBox(
                                  width: 12,
                                ),
                                RatingBarIndicator(
                                  rating:
                                      (Profile.provider?.rate ?? 0).toDouble(),
                                  itemBuilder: (context, index) => Icon(
                                    Icons.star,
                                    color: StyleRepo.yellow,
                                  ),
                                  itemCount: 5,
                                  itemSize: 20.0,
                                  unratedColor:
                                      StyleRepo.white.withOpacity(0.5),
                                  direction: Axis.horizontal,
                                ),
                                SizedBox(width: 10),
                                Text(
                                  "${toPrecision(Profile.provider?.rate ?? 0, 2)}",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall!
                                      .copyWith(color: StyleRepo.yellow),
                                ),
                              ],
                            ),
                          ],
                        )
                      ],
                    );
                  },
                )
              ],
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            left: 0,
            child: Container(
              width: double.infinity,
              height: MediaQuery.of(context).size.height * .8,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              decoration: BoxDecoration(
                color: StyleRepo.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(tr(LocaleKeys.latest_order),
                      style: Theme.of(context).textTheme.titleMedium),
                  SizedBox(
                    height: 7,
                  ),
                  Text(
                    tr(LocaleKeys.requests_sent),
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall!
                        .copyWith(color: StyleRepo.gray),
                  ),
                  SizedBox(
                    height: 19,
                  ),
                  Expanded(
                    child: ListViewPagination.separated(
                      tag: ControllersTags.Orders,
                      fetchApi: controller.fetchOrders,
                      fromJson: OrderCustProvModel.fromJson,
                      errorWidget: (error) => Text(error,
                          style: Theme.of(context).textTheme.titleMedium),
                      onControllerInit: (pagerController) =>
                          controller.pagerControlleOrder = pagerController,
                      separatorBuilder: (_, __) => SizedBox(height: 2),
                      itemBuilder: (context, index, orders) {
                        return CardOrder(Order: orders);
                      },
                    ),
                  ),
                  SizedBox(
                    height: 60,
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
