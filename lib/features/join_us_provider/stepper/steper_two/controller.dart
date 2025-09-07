import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide MultipartFile, FormData;

import 'package:image_picker/image_picker.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/routes/routes.dart';
import 'package:renvo/core/services/rest_api/rest_api.dart';
import 'package:renvo/features/join_us_provider/join_us_provider/controller.dart';
import 'package:renvo/features/join_us_provider/stepper/steper_one/controller.dart';

class StepTwoPageController extends GetxController {
  final step1 = Get.find<StepOnePageController>();
  final joinprov = Get.find<JoinUsProviderPageController>();

  late final TextEditingController description;
  final RxList<XFile> uploadedPhotos = <XFile>[].obs;
  List<MultipartFile> galleryImages = [];
  Rx<TimeOfDay?> startTime = Rx<TimeOfDay?>(null);
  Rx<TimeOfDay?> endTime = Rx<TimeOfDay?>(null);
  RxBool selectedAnyTime = false.obs;
  void selectAnyTime(bool value) {
    selectedAnyTime.value = value;
  }

  @override
  void onInit() {
    description = TextEditingController();
    super.onInit();
  }

  @override
  void onClose() {
    description.dispose();
    super.onClose();
  }

  String formatTimeOfDay(TimeOfDay time) {
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    return DateFormat('HH:mm').format(dt);
  }

  void confirm() async {
    final formMap = {
      "name": step1.Name.text,
      "phone": step1.phoneNumber.text,
      "description": step1.description.text,
      "start_at": formatTimeOfDay(selectedAnyTime.value
          ? TimeOfDay(hour: 0, minute: 0)
          : startTime.value!),
      "end_at": formatTimeOfDay(selectedAnyTime.value
          ? TimeOfDay(hour: 23, minute: 59)
          : endTime.value!),
      "email": step1.email.text,
      "dial_country_code": "963",
      "address_id": "2",
      "latitude": "9999",
      "longitude": "9999",
      "street_name": "test",
      "street_number": "12345",
      "post_code": "455",
      "city_id": "1",
      "country_id": "1",
      "avatar": await MultipartFile.fromFile(
        step1.image.value,
      ),
    };

    for (int i = 0; i < galleryImages.length; i++) {
      formMap["gallery[$i]"] = galleryImages[i];
    }
    for (int i = 0; i < joinprov.checkCategory.length; i++) {
      formMap["prv_category_ids[$i]"] = joinprov.checkCategory[i];
    }
    ResponseModel response = await APIService.instance.request(Request(
      endPoint: EndPoints.Join_Provider,
      method: RequestMethod.Post,
      copyHeader: {
        'Accept': 'application/json',
        'Content-Type': 'application/json'
      },
      body: FormData.fromMap(formMap),
    ));

    if (response.success) {
      Get.snackbar(
          tr(LocaleKeys.Success), tr(LocaleKeys.Form_submitted_successfully));
    } else {
      Get.snackbar(tr(LocaleKeys.fail), response.message);
    }
    Get.until((route) => route.settings.name == Pages.home.value);
  }

  bool validateCustomFields() {
    bool isValid = true;

    if (uploadedPhotos.length < 2) {
      isValid = false;
    }

    return isValid;
  }

  Future<void> pickImages() async {
    final picker = ImagePicker();
    final pickedFiles = await picker.pickMultiImage();

    if (pickedFiles != null) {
      final totalImages = [...uploadedPhotos, ...pickedFiles];

      if (totalImages.length < 2) {
        Get.snackbar(
          tr(LocaleKeys.alert),
          tr(LocaleKeys.You_must_select_at_least_two_photos),
        );
        return;
      }

      if (totalImages.length > 10) {
        uploadedPhotos.value = totalImages.sublist(0, 10);
        Get.snackbar(tr(LocaleKeys.alert),
            tr(LocaleKeys.You_can_select_up_to_photos_only));
      } else {
        uploadedPhotos.value = totalImages;
      }
    }
    galleryImages.clear();
    for (int i = 0; i < uploadedPhotos.length; i++) {
      galleryImages.add(await MultipartFile.fromFile(
        uploadedPhotos[i].path,
      ));
    }
  }
}
