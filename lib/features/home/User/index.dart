import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:renvo/core/style/repo.dart';
import 'package:renvo/features/home/User/controller.dart';
import 'package:renvo/features/home/User/widgets/HomeCategories.dart';
import 'package:renvo/features/home/User/widgets/HomeStories.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomePageController());
    return Container(
      color: StyleRepo.whiteblue,
      child: CustomScrollView(
        slivers: [
          Homecategories(),
          Homestories(),
        ],
      ),
    );
  }
}
