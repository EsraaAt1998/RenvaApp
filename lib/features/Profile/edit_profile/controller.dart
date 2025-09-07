import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart' hide MultipartFile, FormData;
import 'package:image_picker/image_picker.dart';
import 'package:renvo/core/config/app_builder.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/routes/routes.dart';
import 'package:renvo/features/Profile/profile/controller.dart';
import 'package:renvo/features/Profile/model/ProfileModel.dart';
import '../../../core/services/rest_api/rest_api.dart';

class EditProfilePageController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  Rx<String> image = "".obs;
  final myProfile = Get.find<ProfilePageController>();
  final AppBuilder appBuilder = Get.find();
  late final ProfileModel args;
  final RxList<XFile> uploadedPhotos = <XFile>[].obs;
  List<MultipartFile> galleryImages = [];
  pickImage() async {
    XFile? picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked == null) return;

    image.value = picked.path;
  }

  late TextEditingController email,
      First_name,
      Last_name,
      gender,
      phoneNumber,
      National_number;
  @override
  onInit() {
    email = TextEditingController();
    First_name = TextEditingController();
    Last_name = TextEditingController();
    National_number = TextEditingController();
    gender = TextEditingController();
    phoneNumber = TextEditingController();

    args = Get.arguments;
    fetchProfile();
    super.onInit();
  }

  @override
  onClose() {
    email.dispose();
    First_name.dispose();
    Last_name.dispose();
    National_number.dispose();
    gender.dispose();
    super.onClose();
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

  void UpdateProfile() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: EndPoints.Update_profile,
        method: RequestMethod.Post,
        copyHeader: {
          'Accept': 'application/json',
          'Content-Type': 'application/json'
        },
        body: FormData.fromMap(
          {
            "id": args.id,
            "first_name": First_name.text,
            "last_name": Last_name.text,
            "gender_id": gender.text,
            "phone": phoneNumber.text,
            "nationalID": National_number.text,
            "dial_country_code": "963",
            "email": email.text,
            "avatar": await MultipartFile.fromFile(image.value),
          },
        ),
      ),
    );

    if (response.success) {
      myProfile.controllerHome.fetchProfile();
      Get.until((route) => route.settings.name == Pages.home.value);
      Get.snackbar(
          tr(LocaleKeys.Success), tr(LocaleKeys.profile_update_success));
    } else {
      Get.snackbar(tr(LocaleKeys.Error), tr(LocaleKeys.profile_update_failed));
    }
  }

  void fetchProfile() async {
    First_name.text =
        appBuilder.IsProvider == "true" ? args.provider!.name : args.firstName;
    Last_name.text =
        appBuilder.IsProvider == "true" ? args.provider!.name : args.lastName;
    email.text = appBuilder.IsProvider == "true"
        ? args.provider!.email.toString()
        : args.email.toString();
    National_number.text =
        appBuilder.IsProvider == "false" ? args.nationalId : "";
    phoneNumber.text =
        appBuilder.IsProvider == "true" ? args.provider!.phone : args.phone;
    gender.text =
        appBuilder.IsProvider == "true" ? args.provider!.gender : args.gender;
    image.value = appBuilder.IsProvider == "true"
        ? args.provider!.avatar.originalUrl
        : args.avatar.originalUrl;
  }
}
