import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/routes/routes.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/features/MyOrder/CancelOrder/index.dart';
import 'package:renvo/core/models/OrderCustProv.dart';
import 'package:renvo/features/MyOrder/MyOrders/controller.dart';
import 'package:renvo/gen/assets.gen.dart';

class Popup extends StatelessWidget {
  final Widget icon;
  final OrderCustProvModel? orderOffer;
  const Popup({super.key, required this.icon, this.orderOffer});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MyOrderPageController>();
    return IconButton(
      icon: icon,
      onPressed: () async {
        final RenderBox button = context.findRenderObject() as RenderBox;
        final RenderBox overlay =
            Overlay.of(context).context.findRenderObject() as RenderBox;
        final Offset offset =
            button.localToGlobal(Offset.zero, ancestor: overlay);
        final RelativeRect position = RelativeRect.fromLTRB(
          offset.dx,
          offset.dy + 40,
          0,
          0,
        );

        showMenu(
          color: StyleRepo.white,
          context: context,
          position: position,
          items: [
            PopupMenuItem(
              onTap: () {
                controller.appBuilder.IsProvider.value == "false"
                    ? Get.toNamed(Pages.orderDetails.value,
                        arguments: {'order': orderOffer, 'isButtomn': false})
                    : Get.toNamed(Pages.OfferDetails.value, arguments: {
                        'orderId': orderOffer!.id,
                        'offer': orderOffer!.prov_offer,
                        'isDelete': false,
                      });
              },
              child: Row(
                children: [
                  Assets.icons.eye.svg(),
                  const SizedBox(width: 4),
                  Text(
                    tr(LocaleKeys.View_details),
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ],
              ),
            ),
            if (orderOffer != null)
              PopupMenuItem(
                child: IconButton(
                  onPressed: () {
                    Get.back();
                    Get.bottomSheet(
                      CancelBottomSheet(OrderId: orderOffer!.id),
                      isScrollControlled: true,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      backgroundColor: StyleRepo.white,
                    );
                  },
                  icon: Row(
                    children: [
                      Assets.icons.cancel.svg(),
                      const SizedBox(width: 4),
                      Text(
                        tr(LocaleKeys.Cancel_service),
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium!
                            .copyWith(color: StyleRepo.red),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
