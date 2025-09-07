import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/config/app_builder.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/routes/routes.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/core/widgets/image.dart';
import 'package:renvo/features/Profile/profile/controller.dart';
import 'package:renvo/features/Profile/model/ProfileModel.dart';
import 'package:renvo/gen/assets.gen.dart';

class AppBarContent extends StatelessWidget {
  final ProfileModel Profile;

  const AppBarContent({super.key, required this.Profile});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfilePageController>();
    final appBuilder = Get.find<AppBuilder>();

    return Container(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
              physics: NeverScrollableScrollPhysics(),
              child: Padding(
                  padding: const EdgeInsets.only(top: 40),
                  child: Obx(
                    () => Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        FormField<String>(
                          initialValue: appBuilder.IsProvider == "true"
                              ? Profile.provider!.avatar.originalUrl.toString()
                              : Profile.avatar.originalUrl.toString(),
                          builder: (state) {
                            return Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Stack(
                                  children: [
                                    controller.image.value.isNotEmpty
                                        ? AppImage(
                                            height: 140,
                                            width: 140,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                            ),
                                            path: controller.image.value,
                                            type: ImageType.File,
                                            fit: BoxFit.cover,
                                          )
                                        : AppImage(
                                            path:
                                                appBuilder.IsProvider == "true"
                                                    ? Profile.provider!.avatar
                                                        .originalUrl
                                                        .toString()
                                                    : Profile.avatar.originalUrl
                                                        .toString(),
                                            type: ImageType.CachedNetwork,
                                            height: 140,
                                            width: 140,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                    Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: TextButton(
                                        onPressed: () async {
                                          await controller.pickImage();
                                          state.didChange(
                                              controller.image.value);
                                          controller.image.refresh();
                                        },
                                        style: TextButton.styleFrom(
                                          padding: EdgeInsets.zero,
                                          shape: const CircleBorder(),
                                        ),
                                        child: Container(
                                          width: 41,
                                          height: 41,
                                          decoration: const BoxDecoration(
                                            color: StyleRepo.white,
                                            shape: BoxShape.circle,
                                          ),
                                          child: Assets.icons.camera.svg(),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: 10),
                        Text(
                          appBuilder.IsProvider == "true"
                              ? Profile.provider!.name
                              : Profile.firstName + " " + Profile.lastName,
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall!
                              .copyWith(color: StyleRepo.blue),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          appBuilder.IsProvider == "true"
                              ? Profile.provider!.phone
                              : Profile.phone,
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall!
                              .copyWith(color: StyleRepo.blue),
                        ),
                        TextButton(
                          onPressed: () => appBuilder.IsProvider.value == "true"
                              ? Get.toNamed(
                                  Pages.update_provider.value,
                                )
                              : Get.toNamed(Pages.Edit_profile.value,
                                  arguments:
                                      controller.controllerHome.Profile.value),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(tr(LocaleKeys.Edit_profile),
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall!
                                      .copyWith(color: StyleRepo.blue)),
                              const SizedBox(width: 5),
                              Assets.icons.arrowRight.svg(),
                            ],
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Column(
                              children: [
                                Text(
                                  appBuilder.IsProvider == "true"
                                      ? Profile.provider!.completedOrdersCnt
                                          .toString()
                                      : Profile.ordersCnt.toString(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall!
                                      .copyWith(color: StyleRepo.blue),
                                ),
                                Text(
                                  tr(LocaleKeys.orders),
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall!
                                      .copyWith(color: StyleRepo.blue),
                                )
                              ],
                            ),
                            Column(
                              children: [
                                Text(
                                  appBuilder.IsProvider == "true"
                                      ? Profile.provider!.balance.toString()
                                      : Profile.points.toString(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall!
                                      .copyWith(color: StyleRepo.blue),
                                ),
                                Text(
                                  tr(LocaleKeys.Points),
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall!
                                      .copyWith(color: StyleRepo.blue),
                                )
                              ],
                            ),
                            Column(
                              children: [
                                Text(
                                  appBuilder.IsProvider == "true"
                                      ? Profile.provider!.pendingOrdersCnt
                                          .toString()
                                      : Profile.pointsInSp.toString(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall!
                                      .copyWith(color: StyleRepo.blue),
                                ),
                                Text(
                                  tr(LocaleKeys.orders),
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall!
                                      .copyWith(color: StyleRepo.blue),
                                )
                              ],
                            )
                          ],
                        )
                      ],
                    ),
                  )));
        },
      ),
    );
  }
}
