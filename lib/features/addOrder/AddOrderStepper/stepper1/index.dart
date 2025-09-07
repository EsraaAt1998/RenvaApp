import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/features/addOrder/AddOrderStepper/controller.dart';
import 'package:renvo/features/addOrder/AddOrderStepper/stepper1/controller.dart';

class Steper1Page extends StatelessWidget {
  const Steper1Page({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Steper1PageController());
    final stepperController = Get.find<AddOrderSteperPageController>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
          key: stepperController.formKeyStep1,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                tr(LocaleKeys.choose_service_time_type),
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium!
                    .copyWith(color: StyleRepo.gray),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(
                height: 28,
              ),
              Obx(() {
                return FormField<bool>(
                  initialValue: controller.selectedAnyTime.value,
                  validator: (value) {
                    if (value == null) {
                      return tr(LocaleKeys.please_select_option);
                    }
                    return null;
                  },
                  builder: (field) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        InkWell(
                          onTap: () {
                            controller.selectAnyTime(true);
                            field.didChange(true);
                          },
                          child: Container(
                            width: 300,
                            padding: const EdgeInsets.symmetric(
                                vertical: 16, horizontal: 16),
                            margin: const EdgeInsets.only(bottom: 10),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: field.hasError
                                    ? StyleRepo.red
                                    : StyleRepo.gray,
                              ),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  (controller.selectedAnyTime.value == true)
                                      ? Icons.radio_button_checked
                                      : Icons.radio_button_unchecked,
                                  color:
                                      (controller.selectedAnyTime.value == true)
                                          ? StyleRepo.blue
                                          : StyleRepo.gray,
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  tr(LocaleKeys.as_soon_as_possible),
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                              ],
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            controller.selectAnyTime(false);
                            field.didChange(false);
                          },
                          child: Container(
                            width: 300,
                            padding: const EdgeInsets.symmetric(
                                vertical: 16, horizontal: 16),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: field.hasError
                                    ? StyleRepo.red
                                    : StyleRepo.gray,
                              ),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  (controller.selectedAnyTime.value == false)
                                      ? Icons.radio_button_checked
                                      : Icons.radio_button_unchecked,
                                  color: (controller.selectedAnyTime.value ==
                                          false)
                                      ? StyleRepo.blue
                                      : StyleRepo.gray,
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  tr(LocaleKeys.specific_date),
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (field.hasError)
                          Padding(
                            padding: const EdgeInsets.only(top: 8, left: 12),
                            child: Text(
                              field.errorText ?? '',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall!
                                  .copyWith(color: StyleRepo.red),
                            ),
                          ),
                      ],
                    );
                  },
                );
              }),
              const SizedBox(height: 16),
              Obx(() {
                if (controller.selectedAnyTime.value == null ||
                    controller.selectedAnyTime.value == true)
                  return SizedBox.shrink();
                return FormField<DateTime>(
                  validator: (value) {
                    if (controller.selectedDate.value == null) {
                      return tr(LocaleKeys.select_a_date);
                    }
                    return null;
                  },
                  builder: (field) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () async {
                            await controller.selectDate(
                                controller.selectedDate, context);
                            field.didChange(controller.selectedDate.value);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 14, horizontal: 20),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: field.hasError
                                    ? StyleRepo.red
                                    : StyleRepo.gray,
                              ),
                              borderRadius: BorderRadius.circular(12),
                              color: StyleRepo.lightGrey2,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  controller.selectedDate.value != null
                                      ? DateFormat.yMMMd().format(
                                          controller.selectedDate.value!)
                                      : tr(LocaleKeys.select_a_date),
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                                const Icon(Icons.calendar_today, size: 20),
                              ],
                            ),
                          ),
                        ),
                        if (field.hasError)
                          Padding(
                            padding: const EdgeInsets.only(top: 8, left: 12),
                            child: Text(
                              field.errorText ?? '',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall!
                                  .copyWith(color: StyleRepo.red),
                            ),
                          ),
                      ],
                    );
                  },
                );
              }),
              const SizedBox(height: 16),
              Obx(() {
                if (controller.selectedAnyTime.value == null ||
                    controller.selectedAnyTime.value == true)
                  return SizedBox.shrink();
                return FormField<bool>(
                  validator: (value) {
                    if (controller.startTime.value == null ||
                        controller.endTime.value == null) {
                      return tr(LocaleKeys.please_select_start_end_time);
                    }
                    return null;
                  },
                  builder: (field) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  controller.selectTime(
                                      controller.startTime, context);
                                  field.didChange(true);
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 14, horizontal: 20),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: field.hasError
                                          ? StyleRepo.red
                                          : StyleRepo.gray,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                    color: StyleRepo.lightGrey2,
                                  ),
                                  child: Text(
                                      controller.startTime.value
                                              ?.format(context) ??
                                          tr(LocaleKeys.From),
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  controller.selectTime(
                                      controller.endTime, context);
                                  field.didChange(true);
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 14, horizontal: 20),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: field.hasError
                                          ? StyleRepo.red
                                          : StyleRepo.gray,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                    color: StyleRepo.lightGrey2,
                                  ),
                                  child: Text(
                                      controller.endTime.value
                                              ?.format(context) ??
                                          tr(LocaleKeys.To),
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge),
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (field.hasError)
                          Padding(
                            padding: const EdgeInsets.only(top: 8, left: 12),
                            child: Text(field.errorText ?? '',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall!
                                    .copyWith(color: StyleRepo.red)),
                          ),
                      ],
                    );
                  },
                );
              }),
            ],
          )),
    );
  }
}
