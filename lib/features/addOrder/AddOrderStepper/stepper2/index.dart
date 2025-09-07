import 'package:dotted_border/dotted_border.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/features/addOrder/AddOrderStepper/controller.dart';
import 'package:renvo/features/addOrder/AddOrderStepper/stepper2/controller.dart';
import 'package:renvo/features/addOrder/AddOrderStepper/stepper2/widgets/RangeSlider.dart';
import 'package:renvo/features/addOrder/AddOrderStepper/stepper2/widgets/uploadPhoto.dart';

class Steper2Page extends StatelessWidget {
  const Steper2Page({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Steper2PageController());
    final stepperController = Get.find<AddOrderSteperPageController>();

    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Form(
          key: stepperController.formKeyStep2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(tr(LocaleKeys.Complete_Order),
                    style: Theme.of(context).textTheme.titleMedium),
              ),
              SizedBox(height: 70),
              RangeSliderWidget(),
              SizedBox(height: 60),
              Text(tr(LocaleKeys.Upload_Photos)),
              const SizedBox(height: 5),
              UploadPhotoOrder(),
              const SizedBox(height: 20),
              Text(tr(LocaleKeys.Description)),
              const SizedBox(height: 5),
              FormField<String>(
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return tr(LocaleKeys.This_field_is_required);
                  }
                  return null;
                },
                builder: (FormFieldState<String> state) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DottedBorder(
                        color: state.hasError
                            ? StyleRepo.red
                            : StyleRepo.gray.withOpacity(0.4),
                        borderType: BorderType.RRect,
                        radius: Radius.circular(12),
                        dashPattern: [6, 4],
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
                            ),
                            onChanged: (value) => state.didChange(value),
                          ),
                        ),
                      ),
                      if (state.hasError)
                        Padding(
                          padding: const EdgeInsets.only(top: 8, left: 8),
                          child: Text(
                            state.errorText ?? '',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall!
                                .copyWith(color: StyleRepo.red),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
