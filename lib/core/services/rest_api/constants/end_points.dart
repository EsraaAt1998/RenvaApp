// ignore_for_file: constant_identifier_names, non_constant_identifier_names

abstract class EndPoints {
  //##########  Base Url  ##########
  static const String baseUrl = 'http://94.72.98.154/renva/public/api/';

  //Auth
  static const login = "v1/login";
  static const Profile = "v1/profile";
  static const register = "v1/register";
  static const Verify = "v1/verify-otp";
  static const ForgetPass = "v1/forget_password";
  static const ResendPass = "v1/reset_password";
  static SubCategory(int id) => "v1/sub_categories/$id";
  static const Update_profile = "v1/update";
  static const Update_provider = "v1/provider/update";
  static const Join_Provider = "v1/join_as_provider";
  static const categories = "v1/provider_categories";
  static Provider(int id) => "v1/provider/$id";
  static const AllOrders = "v1/orders_by_status";
  static const addOrders = "v1/orders";
  static const provOrders = "v1/orders_by_status";
  static const addoffer = "v1/offers";
  static const orderOffer = "v1/provider_orders";
  static const orderCust = "v1/customer/orders";

  static orderOffers(int? id) => "v1/order/offers/$id";
  static ShowOffer(int id) => "v1/offers/$id";
  static const AcceptOffer = "v1/offers/accept";
  static const ReviewProvider = "v1/orders/customer/review";
  static const EndOrder = "v1/orders/provider/end";
  static DeleteOrder(int id) => "v1/orders/$id";
  static DeleteOffer(int id) => "v1/offers/$id";
  static const CancelReason = "v1/order_cancel_reasons";
  static const CancelOrderCustomer = "v1/orders/cancel";
  static const CancelOrderProvider = "v1/orders/provider/cancel";
  static const DeclineOffer = "v1/offers/decline";
  // Content
}
