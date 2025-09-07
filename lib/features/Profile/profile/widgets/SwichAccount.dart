import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/config/app_builder.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/features/MyOrder/MyOrders/controller.dart';
import 'package:renvo/features/Profile/profile/controller.dart';
import 'package:renvo/gen/assets.gen.dart';

class SwitchAccount extends StatelessWidget {
  const SwitchAccount({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfilePageController>();
    final appBuilder = Get.find<AppBuilder>();

    return Obx(
      () => Container(
        height: 54,
        width: controller.containerWidth,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(27),
          border: Border.all(color: StyleRepo.black),
          color: controller.isProvider.value
              ? StyleRepo.blue.withValues(alpha: 0.2)
              : StyleRepo.green.withValues(alpha: 0.2),
        ),
        child: GestureDetector(
          onHorizontalDragUpdate: (details) {
            controller.dragOffset.value += details.delta.dx;
            if (controller.dragOffset.value < 0)
              controller.dragOffset.value = 0;
            if (controller.dragOffset.value > controller.containerWidth - 60)
              controller.dragOffset.value = controller.containerWidth - 60;
          },
          onHorizontalDragEnd: (_) {
            if (controller.dragOffset.value > controller.maxDrag * 0.7) {
              controller.isProvider.value = !controller.isProvider.value;
              appBuilder.setProvider(controller.isProvider.value.toString());
              controller.animateDragOffsetToZero();
              if (Get.isRegistered<MyOrderPageController>()) {
                final MyOrderController = Get.find<MyOrderPageController>();
                MyOrderController.pagerControllerwaiting.refreshData();
                MyOrderController.pagerControllerProccesing.refreshData();
                MyOrderController.pagerControllerCompleted.refreshData();
                MyOrderController.pagerControllerCanceld.refreshData();
              }
            }
          },
          child: Row(
            children: [
              SizedBox(
                width: 5,
              ),
              Transform.translate(
                offset: Offset(controller.dragOffset.value, 0),
                child: Transform.rotate(
                  angle: (controller.dragOffset.value / controller.maxDrag) *
                      2 *
                      3.14,
                  alignment: Alignment.center,
                  child: controller.isProvider.value
                      ? Assets.icons.user.svg()
                      : Assets.icons.provider.svg(),
                ),
              ),
              Expanded(
                child: Text(
                  controller.isProvider.value == false
                      ? tr(LocaleKeys.Login_as_a_service_provider)
                      : tr(LocaleKeys.Login_user),
                  style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      color: controller.isProvider.value
                          ? StyleRepo.blue
                          : StyleRepo.green),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
