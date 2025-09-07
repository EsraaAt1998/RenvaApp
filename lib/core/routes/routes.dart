import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/features/MyOrder/ViewOffer/index.dart';
import 'package:renvo/features/MyOrder/OfferDetails/index.dart';
import 'package:renvo/features/Profile/edit_profile/index.dart';
import 'package:renvo/features/Profile/update_provider/index.dart';
import 'package:renvo/features/addOrder/viewOrder/index.dart';
import 'package:renvo/features/addOrder/Category/index.dart';
import 'package:renvo/features/addOrder/SubCategory/index.dart';
import 'package:renvo/features/addOrder/AddOrderStepper/index.dart';
import 'package:renvo/features/auth/Resend%20Password/index.dart';
import 'package:renvo/features/auth/Verify/index.dart';
import 'package:renvo/features/auth/complete_information/index.dart';
import 'package:renvo/features/auth/login/index.dart';
import 'package:renvo/features/auth/register/index.dart';
import 'package:renvo/features/Stories/index.dart';
import 'package:renvo/features/home/Provider/AddOffer/AddOfferStepper/PageOne/index.dart';
import 'package:renvo/features/home/Provider/AddOffer/AddOfferStepper/PageThree/index.dart';
import 'package:renvo/features/home/Provider/AddOffer/AddOfferStepper/PageTwo/index.dart';
import 'package:renvo/features/home/Provider/AddOffer/AddOfferStepper/reviewOffer/index.dart';
import 'package:renvo/features/home/Provider/OrderDetails/index.dart';
import 'package:renvo/features/home/Provider/providerHome/index.dart';
import 'package:renvo/features/join_us_provider/join_us_provider/index.dart';
import 'package:renvo/features/join_us_provider/join_us_provider/widgets/join_us_provider_form.dart';
import 'package:renvo/features/main/index.dart';
import 'package:renvo/features/splash/index.dart';

class AppRouting {
  static GetPage unknownRoute =
      GetPage(name: "/unknown", page: () => SizedBox());

  static GetPage initialRoute = GetPage(
    name: "/",
    page: () => SplashScreen(),
  );

  static List<GetPage> routes = [
    initialRoute,
    ...Pages.values.map((e) => e.page),
  ];
}

enum Pages {
  //Auth
  login,
  register,
  complete,
  verify,
  ResendPass,

  //
  home,
  homeProvider,

//
  Stories,
  AddOrder,
  JoinProvider,
  ProviderInfo,
  Subcategory,
  AddOrderSteper,
  Vieworder,
  orderDetails,
  addOffer1page,
  addOffer2page,
  addOffer3page,
  reviewOffer,
  viewOfferCust,
  OfferDetails,

//
  Edit_profile,
  update_provider;

  String get value => '/$name';

  GetPage get page => switch (this) {
        home => GetPage(
            name: value,
            page: () => MainPage(),
          ),
        homeProvider => GetPage(
            name: value,
            page: () => HomePageProvider(),
          ),
        login => GetPage(
            name: value,
            page: () => LoginPage(),
          ),
        register => GetPage(
            name: value,
            page: () => RegisterPage(),
          ),
        complete => GetPage(
            name: value,
            page: () => CompleteInformationPage(),
          ),
        verify => GetPage(
            name: value,
            page: () => VerifyPage(),
          ),
        Edit_profile => GetPage(
            name: value,
            page: () => EditProfilePage(),
          ),
        update_provider => GetPage(
            name: value,
            page: () => UpdateProviderPage(),
          ),
        Stories => GetPage(
            name: value,
            page: () => StoriesPage(),
          ),
        AddOrder => GetPage(
            name: value,
            page: () => AddOrderPage(),
          ),
        ResendPass => GetPage(
            name: value,
            page: () => ResendPassPage(),
          ),
        JoinProvider => GetPage(
            name: value,
            page: () => JoinUsProviderPage(),
          ),
        ProviderInfo => GetPage(
            name: value,
            page: () => JoinUsProviderForm(),
          ),
        AddOrderSteper => GetPage(
            name: value,
            page: () => AddOrderSteperPage(),
          ),
        Subcategory => GetPage(name: value, page: () => SubcategoryPage()),
        Vieworder => GetPage(name: value, page: () => ViewOrderPage()),
        orderDetails => GetPage(
            name: value,
            page: () => OrderDetailsPage(),
          ),
        addOffer1page => GetPage(
            name: value,
            page: () => Page1offerPage(),
          ),
        addOffer2page => GetPage(
            name: value,
            page: () => Page2offerPage(),
          ),
        addOffer3page => GetPage(
            name: value,
            page: () => Page3offerPage(),
          ),
        reviewOffer => GetPage(
            name: value,
            page: () => ReviewOfferPage(),
          ),
        viewOfferCust => GetPage(
            name: value,
            page: () => OrderOffersPage(),
          ),
        OfferDetails => GetPage(
            name: value,
            page: () => OfferDetailsPage(),
          ),
      };
}
