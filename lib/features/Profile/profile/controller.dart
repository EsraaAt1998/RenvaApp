import 'package:easy_localization/easy_localization.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:renvo/core/config/app_builder.dart';
import 'package:renvo/core/localization/localization.dart';
import 'package:renvo/features/Profile/model/ProfileModel.dart';
import 'package:renvo/features/main/controller.dart';

class ProfilePageController extends GetxController {
  final AppBuilder appBuilder = Get.find();
  final controllerHome = Get.find<MainPageController>();
  final double containerWidth = 369;
  double get maxDrag => containerWidth;
  var isArabic = false.obs;

  final RxDouble dragOffset = 0.0.obs;
  final RxBool isProvider = false.obs;
  final RxList<Category> providerCategories = <Category>[].obs;
  void animateDragOffsetToZero() async {
    while (dragOffset.value > 0) {
      await Future.delayed(Duration(milliseconds: 5)); // حوالي 60fps
      dragOffset.value = (dragOffset.value - 10).clamp(0, maxDrag);
    }
  }

  Rx<String> image = "".obs;

  pickImage() async {
    XFile? picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked == null) return;

    image.value = picked.path;
  }

  @override
  onInit() {
    if (appBuilder.IsProvider == "true") {
      isProvider.value = true;
    }
    super.onInit();
  }

  void toggleLanguage() {
    isArabic.value = !isArabic.value;
    if (isArabic.value) {
      Get.context?.setLocale(AppLocalization.ar.locale);
      Get.updateLocale(AppLocalization.ar.locale);
    } else {
      Get.context?.setLocale(AppLocalization.en.locale);
      Get.updateLocale(AppLocalization.en.locale);
    }
  }
}
