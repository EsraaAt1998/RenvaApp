import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/features/join_us_provider/stepper/steper_two/controller.dart';
import '../../../../../core/localization/strings.dart';
import '../../../../../core/style/repo.dart';

class UploadPhotoField extends StatelessWidget {
  const UploadPhotoField({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<StepTwoPageController>();

    return FormField<List<File>>(
      validator: (value) {
        if (value == null || value.length < 2) {
          tr(LocaleKeys.You_must_select_at_least_two_photos);
        }
        return null;
      },
      builder: (FormFieldState<List<File>> state) {
        return Obx(() {
          if (controller.uploadedPhotos.isEmpty) {
            return GestureDetector(
              onTap: () async {
                await controller.pickImages();
                state.didChange(controller.uploadedPhotos
                    .map((xfile) => File(xfile.path))
                    .toList());
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DottedBorder(
                    color: StyleRepo.gray.withOpacity(0.4),
                    borderType: BorderType.RRect,
                    radius: Radius.circular(12),
                    dashPattern: [6, 4],
                    child: Container(
                      padding: EdgeInsets.all(12),
                      width: double.infinity,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.upload, color: StyleRepo.gray),
                          SizedBox(height: 8),
                          Text(tr(LocaleKeys.Upload_Photos),
                              style: TextStyle(color: StyleRepo.gray)),
                        ],
                      ),
                    ),
                  ),
                  if (state.hasError)
                    Padding(
                      padding: const EdgeInsets.only(top: 8, left: 8),
                      child: Text(
                        state.errorText!,
                        style: TextStyle(color: StyleRepo.red),
                      ),
                    ),
                ],
              ),
            );
          } else {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DottedBorder(
                  color: StyleRepo.gray.withOpacity(0.4),
                  borderType: BorderType.RRect,
                  radius: Radius.circular(12),
                  dashPattern: [6, 4],
                  child: Container(
                    padding: EdgeInsets.all(12),
                    width: double.infinity,
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        ...controller.uploadedPhotos.map((xfile) => Stack(
                              alignment: Alignment.topRight,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.file(
                                    File(xfile.path),
                                    width: 60,
                                    height: 60,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    controller.uploadedPhotos.remove(xfile);
                                    state.didChange(controller.uploadedPhotos
                                        .map((xfile) => File(xfile.path))
                                        .toList());
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: StyleRepo.black.withOpacity(0.5),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(Icons.close,
                                        size: 16, color: StyleRepo.white),
                                  ),
                                ),
                              ],
                            )),
                        GestureDetector(
                          onTap: () async {
                            await controller.pickImages();
                            state.didChange(controller.uploadedPhotos
                                .map((xfile) => File(xfile.path))
                                .toList());
                          },
                          child: Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: StyleRepo.gray.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: StyleRepo.gray),
                            ),
                            child: Icon(
                              Icons.add,
                              size: 35,
                              color: StyleRepo.gray,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (state.hasError)
                  Padding(
                    padding: const EdgeInsets.only(top: 8, left: 8),
                    child: Text(
                      state.errorText!,
                      style: TextStyle(color: StyleRepo.red),
                    ),
                  ),
              ],
            );
          }
        });
      },
    );
  }
}
