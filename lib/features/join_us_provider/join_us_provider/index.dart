import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/routes/routes.dart';
import 'package:renvo/core/services/state_management/state_management/widgets/obs_widget.dart';
import 'package:renvo/features/home/User/controller.dart';
import 'package:renvo/features/join_us_provider/join_us_provider/widgets/servicesCard.dart';
import '../../../core/localization/strings.dart';
import '../../../core/style/repo.dart';
import '../../../gen/assets.gen.dart';
import 'controller.dart';

class JoinUsProviderPage extends StatelessWidget {
  JoinUsProviderPage({super.key});
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(JoinUsProviderPageController());
    final controllerCat = Get.find<HomePageController>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: StyleRepo.blue,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Container(
            height: 30,
            width: 30,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              border: Border.all(color: StyleRepo.white),
            ),
            child: Center(
              child: Icon(Icons.arrow_back_ios_rounded,
                  size: 20, color: StyleRepo.white),
            ),
          ),
          iconSize: 24,
        ),
      ),
      body: Container(
        padding: EdgeInsets.all(30),
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: StyleRepo.black.withOpacity(0.25),
              blurRadius: 4,
              offset: Offset(0, 4),
            ),
          ],
          gradient: LinearGradient(
            colors: [
              StyleRepo.blue,
              StyleRepo.whiteblue,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                tr(LocaleKeys.SelectServicesType),
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall!
                    .copyWith(color: StyleRepo.white),
              ),
              SizedBox(
                height: 21,
              ),
              Center(
                child: Text(
                  tr(LocaleKeys.WelcomeToRenva),
                  style: Theme.of(context)
                      .textTheme
                      .labelSmall!
                      .copyWith(color: StyleRepo.white),
                ),
              ),
              SizedBox(
                height: 21,
              ),
              ObsListBuilder(
                  obs: controllerCat.Category,
                  builder: (context, Category) {
                    return Column(
                      children: List.generate(
                        Category.length,
                        (index) => ServicesCard(
                          category: controllerCat.Category[index],
                          isChecked: controller.checkboxes[index],
                        ),
                      ),
                    );
                  }),
              SizedBox(
                height: 65,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 100,
        color: StyleRepo.whiteblue,
        padding: EdgeInsets.symmetric(horizontal: 50, vertical: 20),
        child: ElevatedButton(
          onPressed: () {
            final hasAtLeastOne =
                controller.checkboxes.any((element) => element.value);

            if (!hasAtLeastOne) {
              Get.snackbar(
                tr(LocaleKeys.alert),
                tr(LocaleKeys.PleaseSelectAtLeastOneService),
                backgroundColor: StyleRepo.red,
                colorText: StyleRepo.white,
              );
              return;
            }

            Get.toNamed(Pages.ProviderInfo.value);
          },
          child: Text(tr(LocaleKeys.Next),
              style: Theme.of(context)
                  .textTheme
                  .labelLarge!
                  .copyWith(color: StyleRepo.blue)),
          style: ButtonStyle(
            backgroundColor: WidgetStatePropertyAll(StyleRepo.white),
          ),
        ),
      ),
    );
  }
}
