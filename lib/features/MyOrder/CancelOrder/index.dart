import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/services/state_management/state_management/widgets/obs_widget.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/features/MyOrder/CancelOrder/controller.dart';

class CancelBottomSheet extends StatelessWidget {
  final int OrderId;

  const CancelBottomSheet({super.key, required this.OrderId});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CancelController());

    return Container(
        height: MediaQuery.of(context).size.height * 0.60,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        decoration: const BoxDecoration(
          color: StyleRepo.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Center(
            child: Text(
              tr(LocaleKeys.Reason_of_cancelation),
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: StyleRepo.blue,
                  ),
            ),
          ),
          SizedBox(height: 16),
          Text(
            tr(LocaleKeys.Please_specify_the_reason_for_canceling_the_order),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 16),
          Expanded(
            child: ObsListBuilder(
              obs: controller.ressons,
              builder: (context, ressons) {
                return ListView.builder(
                  itemCount: ressons.length,
                  itemBuilder: (context, index) {
                    final reason = ressons[index];
                    return Obx(() {
                      return ListTile(
                        leading: Radio<int>(
                          value: reason.id,
                          groupValue: controller.selectedReasonId.value,
                          onChanged: (val) {
                            controller.selectedReasonId.value = val;
                          },
                        ),
                        title: Text(reason.reasonText),
                      );
                    });
                  },
                );
              },
            ),
          ),
          SizedBox(height: 24),
          Center(
            child: ElevatedButton(
              onPressed: () {
                final selected = controller.selectedReasonId.value;
                if (selected == null) {
                  Get.snackbar(tr(LocaleKeys.alert),
                      tr(LocaleKeys.please_select_cancel_reason));
                } else {
                  controller.CancelOrder(OrderId, selected);
                  Get.back();
                }
              },
              child: Text(tr(LocaleKeys.Send)),
            ),
          ),
          SizedBox(height: 40),
        ]));
  }
}
