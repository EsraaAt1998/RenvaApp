import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:renvo/core/config/app_builder.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/services/state_management/state_management/obs.dart';
import 'package:renvo/features/Profile/model/ProfileModel.dart';

import '../../../../../../core/services/rest_api/rest_api.dart';

class ControllerStepOne extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final formKeyStep1 = GlobalKey<FormState>();
  final RxList<XFile> uploadedPhotos = <XFile>[].obs;
  final RxString photoError = ''.obs;
  final RxList<OldGallery> oldGallery = <OldGallery>[].obs;

  Future<void> pickImageUpdatePhoto() async {
    final List<XFile>? images = await ImagePicker().pickMultiImage();
    if (images == null || images.isEmpty) return;

    int total = uploadedPhotos.length + images.length;
    if (total > 10) {
      Get.snackbar(
        tr(LocaleKeys.Error),
        tr(LocaleKeys.You_can_select_up_to_photos_only),
      );
      return;
    }

    uploadedPhotos.addAll(images);
    photoError.value = '';
  }

  ObsVar<ProfileModel> profile = ObsVar(null);

  final AppBuilder appBuilder = Get.find();
  late final String token;
  var isLoading = false.obs;
  late TextEditingController name, phoneNumber, description;
  RxString image = "".obs;

  void pickImage() async {
    XFile? picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked == null) return;
    image.value = picked.path;
  }

  fetch() async {
    final token = appBuilder.token;
    isLoading.value = true;

    image.value = "";

    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: EndPoints.Profile,
        fromJson: ProfileModel.fromJson,
        header: {"Authorization": "Bearer $token"},
      ),
    );

    if (response.success) {
      profile.value = response.data;
      profile.error = null;

      name.text = profile.value?.provider?.name ?? '';
      phoneNumber.text = profile.value?.provider?.phone ?? '';
      description.text = profile.value?.provider?.description ?? '';
      oldGallery.value = profile.value?.provider?.gallery
              .map(
                (item) => OldGallery(originalUrl: item.originalUrl),
              )
              .toList() ??
          [];
    } else {
      profile.error = response.message;
    }

    isLoading.value = false;
  }

  @override
  void onInit() {
    super.onInit();
    name = TextEditingController();
    phoneNumber = TextEditingController();
    description = TextEditingController();
    token = appBuilder.token!;
    fetch();
  }
}

class OldGallery {
  final String originalUrl;

  OldGallery({required this.originalUrl});

  factory OldGallery.fromJson(Map<String, dynamic> json) {
    return OldGallery(originalUrl: json['originalUrl']);
  }
}
