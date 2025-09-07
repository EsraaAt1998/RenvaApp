import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/widgets/image.dart';
import 'package:renvo/features/join_us_provider/stepper/steper_one/controller.dart';
import '../../../../core/localization/strings.dart';
import '../../../../core/style/repo.dart';
import '../../../../gen/assets.gen.dart';
import 'widget/radio_select.dart';

class StepOnePage extends StatelessWidget {
  const StepOnePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(StepOnePageController());

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: controller.joinprov.formKeyStep1,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: FormField<String>(
                initialValue: controller.image.value,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return tr(LocaleKeys.The_image_is_required);
                  }
                  return null;
                },
                builder: (state) {
                  return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap: () async {
                            await controller.pickImageProvider();
                            state.didChange(controller.image.value);
                          },
                          child: Obx(() => controller.image.isEmpty
                              ? Container(
                                  height: 100,
                                  width: 100,
                                  decoration: BoxDecoration(
                                    color: StyleRepo.lightGrey2,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: state.hasError
                                          ? Theme.of(context).colorScheme.error
                                          : StyleRepo.white,
                                    ),
                                  ),
                                  alignment: Alignment.center,
                                  child: Assets.icons.servicecam.svg(
                                    height: 70,
                                    width: 70,
                                  ),
                                )
                              : AppImage(
                                  path: controller.image.value,
                                  type: ImageType.File,
                                  height: 80,
                                  width: 80,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(),
                                  ),
                                )),
                        ),
                        if (state.hasError) SizedBox(height: 8),
                        if (state.hasError)
                          Text(state.errorText!,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall!
                                  .copyWith(
                                    color: Theme.of(context).colorScheme.error,
                                  )),
                      ]);
                },
              ),
            ),
            const SizedBox(height: 20),
            Text(tr(LocaleKeys.Name),
                style: Theme.of(context).textTheme.bodyMedium),
            TextFormField(
              controller: controller.Name,
              decoration: InputDecoration(
                prefixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(width: 8),
                    Assets.icons.circle.svg(),
                    const SizedBox(width: 8),
                    Assets.icons.line.svg(),
                    const SizedBox(width: 8),
                  ],
                ),
                hintText: tr(LocaleKeys.First_Name),
              ),
              validator: (value) =>
                  value!.isEmpty ? tr(LocaleKeys.This_field_is_required) : null,
            ),
            const SizedBox(height: 16),
            Text(tr(LocaleKeys.Email)),
            TextFormField(
              controller: controller.email,
              decoration: InputDecoration(
                prefixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(width: 8),
                    Assets.icons.message.svg(),
                    const SizedBox(width: 8),
                    Assets.icons.line.svg(),
                    const SizedBox(width: 8),
                  ],
                ),
                hintText: tr(LocaleKeys.user_name_gmail),
              ),
              validator: (value) {
                if (value!.isEmpty)
                  return tr(LocaleKeys.This_field_is_required);
                if (!value.contains("@gmail.com"))
                  return tr(LocaleKeys.Wrong_email);
                return null;
              },
            ),
            const SizedBox(height: 16),
            Text(tr(LocaleKeys.Phone_Number)),
            TextFormField(
              controller: controller.phoneNumber,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                prefixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(width: 8),
                    Assets.icons.call.svg(),
                    const SizedBox(width: 8),
                    Assets.icons.line.svg(),
                    const SizedBox(width: 8),
                  ],
                ),
                hintText: tr(LocaleKeys.Ex),
              ),
              validator: (value) {
                if (value!.isEmpty)
                  return tr(LocaleKeys.This_field_is_required);
                if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                  return tr(LocaleKeys.only_numbers_allowed);
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            Text(tr(LocaleKeys.Gender),
                style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 6),
            DropdownButtonFormField<String>(
              style: Theme.of(context).textTheme.labelMedium,
              value: controller.gender.text.isNotEmpty
                  ? controller.gender.text
                  : null,
              onChanged: (value) {
                controller.gender.text = value!;
              },
              items: [
                DropdownMenuItem(
                  value: '1',
                  child: Text(tr(LocaleKeys.Male)),
                ),
                DropdownMenuItem(
                  value: '2',
                  child: Text(tr(LocaleKeys.Female)),
                ),
              ],
              decoration: InputDecoration(
                prefixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(width: 8),
                    Assets.icons.gender.svg(),
                    const SizedBox(width: 8),
                    Assets.icons.line.svg(),
                    const SizedBox(width: 8),
                  ],
                ),
                hintText: tr(LocaleKeys.Male),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return tr(LocaleKeys.Please_select_gender);
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            const RadioSelect(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
