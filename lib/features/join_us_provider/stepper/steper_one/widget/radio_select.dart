import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/features/join_us_provider/stepper/steper_one/controller.dart';
import '../../../../../core/localization/strings.dart';
import '../../../../../core/style/repo.dart';

class RadioSelect extends StatelessWidget {
  const RadioSelect({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<StepOnePageController>();

    return FormField<String>(builder: (FormFieldState<String> state) {
      return Obx(() => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Radio<bool>(
                    value: true,
                    groupValue: controller.isSpecificPlace.value,
                    activeColor: Theme.of(context).primaryColor,
                    onChanged: (val) {
                      controller.isSpecificPlace.value = true;
                      controller.isAllRegions.value = false;
                    },
                  ),
                  Text(
                    tr(LocaleKeys.specific_place),
                    style: TextStyle(
                      color: controller.isSpecificPlace.value
                          ? Theme.of(context).primaryColor
                          : StyleRepo.gray,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Radio<bool>(
                    value: true,
                    groupValue: controller.isAllRegions.value,
                    activeColor: Theme.of(context).primaryColor,
                    onChanged: (val) {
                      controller.isAllRegions.value = true;
                      controller.isSpecificPlace.value = false;
                    },
                  ),
                  Text(
                    tr(LocaleKeys.all_regions),
                    style: TextStyle(
                      color: controller.isAllRegions.value
                          ? Theme.of(context).primaryColor
                          : StyleRepo.gray,
                    ),
                  ),
                ],
              ),
            ],
          ));
    });
  }
}
