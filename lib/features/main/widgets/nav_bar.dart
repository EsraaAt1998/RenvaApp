import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/config/app_builder.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/routes/routes.dart';
import 'package:renvo/core/services/state_management/state_management/widgets/obs_widget.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/core/widgets/image.dart';
import 'package:renvo/core/widgets/svg_icon.dart';
import 'package:renvo/features/main/controller.dart';
import 'package:renvo/gen/assets.gen.dart';

class FloatingNavBar extends StatelessWidget {
  const FloatingNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MainPageController>();
    final appBuilder = Get.find<AppBuilder>();
    final items = [
      {
        'icon': SvgIcon(
          icon: Assets.icons.logo,
          size: 30,
        ),
        'label': tr(LocaleKeys.home)
      },
      {
        'icon': SvgIcon(
          icon: Assets.icons.myOrder,
          size: 30,
        ),
        'label': tr(LocaleKeys.MyOrder)
      },
      {
        'icon': SvgIcon(
          icon: Assets.icons.add,
          size: 30,
        ),
        'label': tr(LocaleKeys.Add)
      },
      {
        'icon': SvgIcon(
          icon: Assets.icons.chat,
          size: 30,
        ),
        'label': tr(LocaleKeys.Chat)
      },
      {
        'icon': ObsVariableBuilder(
          obs: controller.Profile,
          builder: (context, Profile) {
            return Row(
              children: [
                Profile.avatar.originalUrl.isNotEmpty
                    ? Obx(
                        () => AppImage(
                          path: appBuilder.IsProvider.value == "true"
                              ? Profile.provider!.avatar.originalUrl.toString()
                              : Profile.avatar.originalUrl.toString(),
                          type: ImageType.CachedNetwork,
                          height: 35,
                          width: 35,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: controller.currentPage.value == 4
                                    ? StyleRepo.blue
                                    : StyleRepo.gray,
                                width: 2),
                          ),
                        ),
                      )
                    : AppImage(
                        path: Assets.icons.profile.path,
                        type: ImageType.Asset,
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                        ),
                      ),
              ],
            );
          },
        ),
        'label': tr(LocaleKeys.Profile)
      },
    ];

    return Container(
      height: 70,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: StyleRepo.whiteSmoke,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Obx(
        () => Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
          ColumnInk(
            func: () {
              controller.currentPage.value = 0;
            },
            controller: controller,
            name: items[0]['label'].toString(),
            ico: items[0]['icon'] as SvgIcon,
            color: controller.currentPage.value == 0
                ? StyleRepo.blue
                : StyleRepo.gray,
          ),
          ColumnInk(
            func: () {
              controller.currentPage.value = 1;
            },
            controller: controller,
            name: items[1]['label'].toString(),
            ico: items[1]['icon'] as SvgIcon,
            color: controller.currentPage.value == 1
                ? StyleRepo.blue
                : StyleRepo.gray,
          ),
          if (appBuilder.IsProvider.value == "false")
            ColumnInk(
              func: () {
                Get.toNamed(Pages.AddOrder.value);
              },
              controller: controller,
              name: items[2]['label'].toString(),
              ico: items[2]['icon'] as SvgIcon,
              color: StyleRepo.gray,
            ),
          ColumnInk(
            func: () {
              controller.currentPage.value = 3;
            },
            controller: controller,
            name: items[3]['label'].toString(),
            ico: items[3]['icon'] as SvgIcon,
            color: controller.currentPage.value == 3
                ? StyleRepo.blue
                : StyleRepo.gray,
          ),
          ColumnInk(
            func: () {
              controller.currentPage.value = 4;
            },
            controller: controller,
            name: items[4]['label'].toString(),
            ico: items[4]['icon'] as Widget,
            color: controller.currentPage.value == 4
                ? StyleRepo.blue
                : StyleRepo.gray,
          ),
        ]),
      ),
    );
  }
}

class ColumnInk extends StatelessWidget {
  const ColumnInk({
    super.key,
    required this.controller,
    required this.name,
    required this.ico,
    required this.color,
    required this.func,
  });

  final MainPageController controller;
  final String name;
  final Widget ico;
  final VoidCallback func;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: func,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          IconTheme(
            data: IconThemeData(color: color),
            child: ico,
          ),
          const SizedBox(height: 4),
          Text(
            name,
            style:
                Theme.of(context).textTheme.labelSmall!.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
