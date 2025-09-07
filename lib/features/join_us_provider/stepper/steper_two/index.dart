import 'package:dotted_border/dotted_border.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/features/join_us_provider/stepper/steper_two/controller.dart';

import '../../../../core/localization/strings.dart';
import 'widgets/upload_photo_field.dart';

class StepTwoPage extends StatelessWidget {
  const StepTwoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(StepTwoPageController());

    Future<void> selectTime(Rx<TimeOfDay?> timeField) async {
      final picked = await showTimePicker(
        context: context,
        initialTime: timeField.value ?? TimeOfDay.now(),
      );
      if (picked != null) {
        timeField.value = picked;
      }
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: controller.joinprov.formKeyStep2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(tr(LocaleKeys.Working_Time)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Obx(() => Expanded(
                      child: TextFormField(
                        readOnly: true,
                        onTap: () {
                          if (!controller.selectedAnyTime.value) {
                            selectTime(controller.startTime);
                          }
                        },
                        controller: TextEditingController(
                          text:
                              controller.startTime.value?.format(context) ?? "",
                        ),
                        decoration: InputDecoration(
                          hintText: tr(LocaleKeys.From),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: StyleRepo.gray.withOpacity(0.4),
                            ),
                          ),
                          disabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: StyleRepo.gray.withOpacity(0.4),
                            ),
                          ),
                        ),
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                              color: controller.selectedAnyTime.value
                                  ? StyleRepo.gray
                                  : StyleRepo.black,
                            ),
                      ),
                    )),
                const SizedBox(width: 10),
                Obx(() => Expanded(
                      child: TextFormField(
                        readOnly: true,
                        onTap: () {
                          if (!controller.selectedAnyTime.value) {
                            selectTime(controller.endTime);
                          }
                        },
                        controller: TextEditingController(
                          text: controller.endTime.value?.format(context) ?? "",
                        ),
                        decoration: InputDecoration(
                          hintText: tr(LocaleKeys.To),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: StyleRepo.gray.withOpacity(0.4),
                            ),
                          ),
                          disabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: StyleRepo.gray.withOpacity(0.4),
                            ),
                          ),
                        ),
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                              color: controller.selectedAnyTime.value
                                  ? StyleRepo.gray
                                  : StyleRepo.black,
                            ),
                      ),
                    )),
              ],
            ),
            const SizedBox(height: 15),
            Obx(() {
              bool isSelected = controller.selectedAnyTime.value;

              return FormField<bool>(
                validator: (value) {
                  if (!isSelected) {
                    if (controller.startTime.value == null ||
                        controller.endTime.value == null) {
                      return tr(LocaleKeys
                          .select_both_start_and_end_times_or_Any_Time);
                    }
                  }
                  return null;
                },
                builder: (FormFieldState<bool> field) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextFormField(
                          readOnly: true,
                          onTap: () {
                            if (isSelected) {
                              controller.selectAnyTime(false);
                            } else {
                              controller.selectAnyTime(true);
                              controller.startTime.value = null;
                              controller.endTime.value = null;
                            }
                            field.didChange(true);
                          },
                          decoration: InputDecoration(
                            hintText: tr(LocaleKeys.Any_Time),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: StyleRepo.gray),
                            ),
                            errorStyle: TextStyle(
                              color: StyleRepo.red,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: StyleRepo.gray.withOpacity(0.4),
                              ),
                            ),
                            prefixIcon: Icon(
                              isSelected
                                  ? Icons.radio_button_checked
                                  : Icons.radio_button_unchecked,
                              color: isSelected
                                  ? StyleRepo.blue
                                  : StyleRepo.gray.withOpacity(0.4),
                            ),
                            errorText: field.errorText,
                          ),
                          style: Theme.of(context).textTheme.bodyLarge),
                    ],
                  );
                },
              );
            }),
            const SizedBox(height: 20),
            Text(LocaleKeys.Description),
            const SizedBox(height: 5),
            DottedBorder(
              color: StyleRepo.gray.withOpacity(0.4),
              borderType: BorderType.RRect,
              radius: const Radius.circular(12),
              dashPattern: [10, 4],
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: TextFormField(
                  controller: controller.description,
                  maxLines: 5,
                  decoration: InputDecoration(
                      hintText: tr(LocaleKeys.Description),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                      focusedErrorBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                      errorStyle: TextStyle(
                          color: StyleRepo.red, fontWeight: FontWeight.w500)),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? tr(LocaleKeys.This_field_is_required)
                      : null,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(LocaleKeys.Upload_Photos),
            const SizedBox(height: 5),
            const UploadPhotoField(),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
