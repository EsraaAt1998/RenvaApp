import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide MultipartFile, FormData;
import 'package:easy_localization/easy_localization.dart';
import 'package:image_picker/image_picker.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/features/addOrder/AddOrderStepper/controller.dart';

class Steper2PageController extends AddOrderSteperPageController {
  late final TextEditingController description;
  final Rx<String> image = ''.obs;
  final RxList<XFile> uploadedPhotos = <XFile>[].obs;
  List<MultipartFile> galleryImages = [];
  Rx<RangeValues> priceRange = const RangeValues(0, 400).obs;
  final RxString photoError = ''.obs;

  void updateRange(RangeValues values) {
    priceRange.value = values;
  }

  Future<void> pickImages() async {
    final picker = ImagePicker();
    final pickedFiles = await picker.pickMultiImage();
    final totalImages = [...uploadedPhotos, ...pickedFiles];

    if (totalImages.length > 10) {
      uploadedPhotos.value = totalImages.sublist(0, 10);
      Get.snackbar(tr(LocaleKeys.alert),
          tr(LocaleKeys.You_can_select_up_to_photos_only));
    } else {
      uploadedPhotos.value = totalImages;
    }

    galleryImages.clear();
    for (int i = 0; i < uploadedPhotos.length; i++) {
      galleryImages.add(await MultipartFile.fromFile(
        uploadedPhotos[i].path,
      ));
    }
  }

  bool validateStep2() {
    bool isValid = true;

    if (description.text.trim().isEmpty) {
      Get.snackbar(
        tr(LocaleKeys.alert),
        tr(LocaleKeys.This_field_is_required),
      );
      isValid = false;
    }

    return isValid;
  }

  @override
  void onInit() {
    super.onInit();

    description = TextEditingController();
  }

  @override
  void onClose() {
    description.dispose();
    super.onClose();
  }
}
