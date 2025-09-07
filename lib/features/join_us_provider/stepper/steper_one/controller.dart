import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:image_picker/image_picker.dart';
import 'package:renvo/features/join_us_provider/join_us_provider/controller.dart';

class StepOnePageController extends GetxController {
  final joinprov = Get.find<JoinUsProviderPageController>();
  late final TextEditingController Name,
      email,
      phoneNumber,
      gender,
      description;
  final Rx<String> image = ''.obs;
  RxBool isSpecificPlace = false.obs;
  RxBool isAllRegions = false.obs;
  @override
  void onInit() {
    super.onInit();
    Name = TextEditingController();
    email = TextEditingController();
    phoneNumber = TextEditingController();
    gender = TextEditingController();
    description = TextEditingController();
  }

  @override
  void onClose() {
    Name.dispose();
    email.dispose();
    phoneNumber.dispose();
    gender.dispose();
    description.dispose();
    super.onClose();
  }

  Future<void> pickImageProvider() async {
    final XFile? picked =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      image.value = picked.path;
    }
  }
}
