import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/localization/strings.dart';
import 'package:renvo/core/routes/routes.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/features/home/Provider/AddOffer/AddOfferStepper/PageOne/controller.dart';
import 'package:renvo/gen/assets.gen.dart';

class Page1offerPage extends StatelessWidget {
  const Page1offerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(page1offerController());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: StyleRepo.white,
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
        title: Text(tr(LocaleKeys.AddOffer),
            style: Theme.of(context).textTheme.titleMedium),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: controller.formKey,
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tr(LocaleKeys.Price),
                style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 10),
            TextFormField(
              controller: controller.price,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.attach_money),
                hintText: "Ex: 30 SEK",
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return tr(LocaleKeys.PleaseEnterPrice);
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            Text(tr(LocaleKeys.Duration),
                style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 10),
            Row(children: [
              Expanded(
                child: TextFormField(
                  controller: controller.selectedvalue,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(hintText: tr(LocaleKeys.Value)),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return tr(LocaleKeys.PleaseEnterValue);
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Obx(() => DropdownButtonFormField<String>(
                      value: controller.selectedunit.value.isNotEmpty
                          ? controller.selectedunit.value
                          : null,
                      hint: Text(
                        tr(LocaleKeys.Unit),
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium!
                            .copyWith(color: StyleRepo.gray),
                      ),
                      onChanged: (val) => controller.selectedunit.value = val!,
                      items: controller.unit
                          .map((unit) => DropdownMenuItem(
                              value: unit,
                              child: Text(
                                unit,
                                style: Theme.of(context).textTheme.labelMedium,
                              )))
                          .toList(),
                      validator: (val) {
                        if (val == null || val.trim().isEmpty) {
                          return tr(LocaleKeys.PleaseSelectUnit);
                        }
                        return null;
                      },
                    )),
              ),
            ]),
          ]),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 62),
        child: ElevatedButton(
          onPressed: () {
            if (controller.formKey.currentState!.validate()) {
              Get.toNamed(Pages.addOffer2page.value);
            }
          },
          child: Text(tr(LocaleKeys.continue1)),
        ),
      ),
    );
  }
}
