import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:renvo/core/config/role.dart';

import '../routes/routes.dart';
import '../services/rest_api/rest_api.dart';

class AppBuilder extends GetxService {
  GetStorage box = GetStorage("app");
  RxString IsProvider = "NoThing".obs;
  late Role role;
  String? token;

  loadData() async {
    await box.initStorage;

    if (!box.hasData("role")) {
      setRole(Role.new_user);
    } else {
      role = Role.fromString(box.read("role"));
    }

    if (!box.hasData("Provider")) {
      setProvider("NoThing");
    } else {
      IsProvider.value = box.read("Provider");
    }

    if (box.hasData("token")) {
      token = box.read("token");
    }
  }

  setRole(Role role) {
    this.role = role;
    box.write("role", role.name);
  }

  setProvider(String isProvider) {
    IsProvider.value = isProvider;
    box.write("Provider", isProvider);
  }

  // setUserData(GeneralUser user){}
  setToken(String? token) {
    this.token = token;
    Get.find<APIService>().setToken(token);
    if (token != null) {
      box.write("token", token);
      GetStorage().write('token', token);
    } else {
      box.remove("token");
    }
  }

  logout() {
    setRole(Role.unregistered);
    setProvider("false");
    setToken(null);
    Get.find<APIService>().setToken(null);
  }

  init() async {
    await loadData();

    Get.put(APIService(token: token));

    if (role == Role.unregistered || role == Role.new_user) {
      Get.offNamed(Pages.login.value);
    } else {
      Get.offNamed(Pages.home.value);
    }
  }

  var rotationTurns = 0.0.obs;

  void rotateLogo() {
    rotationTurns.value += 1.0; // دورة واحدة
  }
}
