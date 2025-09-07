import 'package:get/get.dart';
import 'package:renvo/core/models/OrderCustProv.dart';

class OrderDetailsPageController extends GetxController {
  late OrderCustProvModel Order;
  late final args;
  late final int id;
  late final bool isButtomn;

  @override
  onInit() {
    args = Get.arguments as Map;
    isButtomn = args['isButtomn'] as bool;
    Order = args['order'] as OrderCustProvModel;

    super.onInit();
  }
}
