import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/instance_manager.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/features/addOrder/AddOrderStepper/stepper2/controller.dart';

class RangeSliderWidget extends StatelessWidget {
  const RangeSliderWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<Steper2PageController>();
    return Obx(() {
      final values = controller.priceRange.value;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(tr(LocaleKeys.price_range),
                  style: Theme.of(context).textTheme.labelLarge),
              SizedBox(
                height: 20,
              ),
              Text(
                ' ${values.start.round()} - ${values.end.round()} SEK',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: StyleRepo.gray,
                    ),
              ),
            ],
          ),
          RangeSlider(
            values: values,
            min: 0,
            max: 400,
            divisions: 10,
            activeColor: StyleRepo.blue,
            labels: RangeLabels(
              '${values.start.round()} SEK',
              '${values.end.round()} SEK',
            ),
            onChanged: controller.updateRange,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('0 SEK',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium!
                      .copyWith(color: StyleRepo.gray)),
              Text('100 SEK',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium!
                      .copyWith(color: StyleRepo.gray)),
              Text('200 SEK',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium!
                      .copyWith(color: StyleRepo.gray)),
              Text('300 SEK',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium!
                      .copyWith(color: StyleRepo.gray)),
              Text('400 SEK',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium!
                      .copyWith(color: StyleRepo.gray)),
            ],
          ),
        ],
      );
    });
  }
}
