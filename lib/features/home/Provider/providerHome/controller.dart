import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:get/get.dart';
import 'package:renvo/core/config/app_builder.dart';
import 'package:renvo/core/services/pagination/pagination/controller.dart';
import 'package:renvo/core/services/rest_api/rest_api.dart';
import 'package:renvo/core/services/state_management/state_management/obs.dart';
import 'package:renvo/core/models/OrderCustProv.dart';
import 'package:renvo/features/Profile/model/ProfileModel.dart';

class HomePageProviderController extends GetxController {
  ObsVar<ProfileModel> Profile = ObsVar(null);
  ObsList<OrderCustProvModel> orders = ObsList([]);
  final appBuilder = Get.find<AppBuilder>();
  late int id;
  var isLoading = false.obs;
  late PaginationController pagerControlleOrder;
  final RxBool isProvider = false.obs;

  String formatTime(String? timeStr) {
    if (timeStr == null || timeStr.isEmpty) return "-";
    try {
      final time = DateFormat.Hms().parse(timeStr);
      return DateFormat('h:mm a').format(time);
    } catch (e) {
      return "-";
    }
  }

  Future<ResponseModel> fetchOrders(int page, CancelToken cancel) async {
    final token = appBuilder.token;

    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: EndPoints.provOrders,
        header: {
          "Authorization": "Bearer $token",
        },
        params: {
          "page": page,
        },
        cancelToken: cancel,
      ),
    );
    return response;
  }

  refreshData() async {
    await pagerControlleOrder.refreshData();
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
      id = Profile.value!.id;
    } else {
      Profile.error = response.message;
    }
  }

  @override
  onInit() {
    fetchProfile();

    if (appBuilder.IsProvider == "true") {
      isProvider.value = true;
    }
    super.onInit();
  }
}
