import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/features/Profile/update_provider/widgets/steper/step_one/controller_step_one.dart';

class UpdatedPhotoField extends StatelessWidget {
  final FormFieldState<bool> field;

  const UpdatedPhotoField({super.key, required this.field});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ControllerStepOne>();
    return Obx(() {
      final photos = controller.uploadedPhotos;
      final hasError = field.hasError;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DottedBorder(
            color: StyleRepo.gray.withOpacity(0.4),
            borderType: BorderType.RRect,
            radius: const Radius.circular(12),
            dashPattern: const [6, 4],
            child: Container(
              padding: const EdgeInsets.all(12),
              width: double.infinity,
              child: photos.isEmpty
                  ? GestureDetector(
                      onTap: () async {
                        await controller.pickImageUpdatePhoto();
                        field.didChange(true);
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.upload, color: StyleRepo.gray),
                          const SizedBox(height: 8),
                          Text(tr(LocaleKeys.Upload_Photos),
                              style: Theme.of(context).textTheme.bodyMedium),
                        ],
                      ),
                    )
                  : Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        ...photos.map(
                          (xfile) => Stack(
                            alignment: Alignment.topRight,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.file(
                                  File(xfile.path),
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  controller.uploadedPhotos.remove(xfile);
                                  field.didChange(
                                    true,
                                  );
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: StyleRepo.black.withOpacity(0.5),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.close,
                                    size: 16,
                                    color: StyleRepo.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () async {
                            await controller.pickImageUpdatePhoto();
                            field.didChange(true);
                          },
                          child: Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: StyleRepo.gray.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: StyleRepo.gray),
                            ),
                            child: Icon(
                              Icons.add,
                              size: 40,
                              color: StyleRepo.gray,
                            ),
                          ),
                        ),
                      ],
                    ),
            ),
          ),
          if (hasError)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(field.errorText!,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall!
                      .copyWith(color: StyleRepo.red)),
            ),
        ],
      );
    });
  }
}
