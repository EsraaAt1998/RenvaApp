import 'package:easy_localization/easy_localization.dart';
import 'package:get/get.dart';
import 'package:renvo/core/config/app_builder.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/services/state_management/state_management/obs.dart';
import 'package:renvo/features/Profile/model/ProfileModel.dart';

import '../../core/services/rest_api/rest_api.dart';

class MainPageController extends GetxController {
  Rx<int> currentPage = 0.obs;
  ObsVar<ProfileModel> Profile = ObsVar(null);
  final AppBuilder appBuilder = Get.find();

  @override
  onInit() {
    fetchProfile();
    super.onInit();
  }

  void fetchProfile() async {
    final token = appBuilder.token;
    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: EndPoints.Profile,
        fromJson: ProfileModel.fromJson,
        header: {"Authorization": "Bearer $token"},
      ),
    );

    if (response.success) {
      Profile.value = response.data;
    } else {
      Profile.error = response.message;
      Get.snackbar(tr(LocaleKeys.Error), tr(LocaleKeys.error_fetching_profile));
    }
  }
}
