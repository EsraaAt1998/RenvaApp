import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/routes/routes.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/features/home/Provider/AddOffer/AddOfferStepper/PageThree/controller.dart';
import 'package:renvo/gen/assets.gen.dart';

class Page3offerPage extends StatelessWidget {
  const Page3offerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(page3offerController());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: StyleRepo.white,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Container(
            height: 30,
            width: 30,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              border: Border.all(color: StyleRepo.white),
            ),
            child: Center(
              child: Icon(Icons.arrow_back_ios_rounded,
                  size: 20, color: StyleRepo.white),
            ),
          ),
          iconSize: 24,
        ),
        title: Text(tr(LocaleKeys.AddOffer),
            style: Theme.of(context).textTheme.titleMedium),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: controller.formKey,
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Obx(() => Container(
                  padding: EdgeInsets.all(5),
                  width: double.infinity,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: controller.upload.uploadedPhotos
                          .map((xfile) => Padding(
                                padding: const EdgeInsets.only(right: 13),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
                                  child: Image.file(
                                    File(xfile.path),
                                    width: 80,
                                    height: 80,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ))
                          .toList(),
                    ),
                  ),
                )),
            Text(tr(LocaleKeys.Description),
                style: Theme.of(context).textTheme.labelLarge),
            SizedBox(height: 12),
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
                        radius: const Radius.circular(12),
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
                            style: TextStyle(color: StyleRepo.red),
                          ),
                        ),
                    ]);
              },
            ),
          ]),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 62),
        child: ElevatedButton(
          onPressed: () {
            if (controller.validate()) {
              Get.toNamed(Pages.reviewOffer.value);
            }
          },
          child: Text(tr(LocaleKeys.continue1)),
        ),
      ),
    );
  }
}
