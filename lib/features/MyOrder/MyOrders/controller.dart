import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/config/StatusOrder.dart';
import 'package:renvo/core/config/app_builder.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/routes/routes.dart';
import 'package:renvo/core/services/pagination/pagination/controller.dart';
import 'package:renvo/core/services/rest_api/api_service.dart';
import 'package:renvo/core/services/rest_api/constants/end_points.dart';
import 'package:renvo/core/services/rest_api/models/request.dart';
import 'package:renvo/core/services/rest_api/models/response_model.dart';

class MyOrderPageController extends GetxController
    with GetTickerProviderStateMixin {
  final AppBuilder appBuilder = Get.find();
  late PaginationController pagerControllerwaiting,
      pagerControllerProccesing,
      pagerControllerCompleted,
      pagerControllerCanceld;
  late TabController tabController;
  var rating = 0.obs;

  Future<ResponseModel> fetchDataWaiting(int page, CancelToken cancel) async {
    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: appBuilder.IsProvider.value == "true"
            ? EndPoints.orderOffer
            : EndPoints.orderCust,
        params: {
          "page": page,
          "status": "waiting",
        },
        cancelToken: cancel,
      ),
    );
    return response;
  }

  Future<ResponseModel> fetchDataProcessing(
      int page, CancelToken cancel) async {
    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: appBuilder.IsProvider.value == "true"
            ? EndPoints.orderOffer
            : EndPoints.orderCust,
        params: {
          "page": page,
          "status": "processing",
        },
        cancelToken: cancel,
      ),
    );
    return response;
  }

  Future<ResponseModel> fetchDataCompleted(int page, CancelToken cancel) async {
    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: appBuilder.IsProvider.value == "true"
            ? EndPoints.orderOffer
            : EndPoints.orderCust,
        params: {"page": page, "status": "completed"},
        cancelToken: cancel,
      ),
    );
    return response;
  }

  Future<ResponseModel> fetchDataCancelled(int page, CancelToken cancel) async {
    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: appBuilder.IsProvider.value == "true"
            ? EndPoints.orderOffer
            : EndPoints.orderCust,
        params: {"page": page, "status": "cancelled"},
        cancelToken: cancel,
      ),
    );
    return response;
  }

  refreshData() async {
    await pagerControllerwaiting.refreshData();
    await pagerControllerProccesing.refreshData();
    await pagerControllerCompleted.refreshData();
    await pagerControllerCanceld.refreshData();
  }

  void setRating(int value) {
    rating.value = value;
  }

  @override
  void onInit() {
    tabController =
        TabController(length: StatusOrder.values.length, vsync: this);

    super.onInit();
  }

  EndOrder(int id) async {
    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: EndPoints.EndOrder,
        method: RequestMethod.Post,
        body: {
          "order_id": id,
        },
      ),
    );
    if (response.success) {
      pagerControllerCompleted.refreshData();
      pagerControllerProccesing.refreshData();
      Get.snackbar(tr(LocaleKeys.Success), tr(LocaleKeys.Finish_Success));
    } else {
      Get.snackbar(tr(LocaleKeys.Error), tr(LocaleKeys.Finish_Failed));
    }
  }

  refresh() {}
  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }

  DeleteOrder(int id) async {
    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: EndPoints.DeleteOrder(id),
        method: RequestMethod.Delete,
      ),
    );
    if (response.success) {
      Get.until((route) => route.settings.name == Pages.home.value);
      pagerControllerwaiting.refreshData();

      Get.snackbar(tr(LocaleKeys.Success), tr(LocaleKeys.Order_Deleted));
    } else {
      Get.snackbar(tr(LocaleKeys.Error), tr(LocaleKeys.Delete_Failed));
    }
  }
}
