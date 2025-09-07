import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:renvo/core/style/repo.dart';

class Cardcategories extends StatelessWidget {
  final String service;
  final String explain_service;
  final SvgPicture picture;
  Cardcategories(
      {super.key,
      required this.service,
      required this.explain_service,
      required this.picture});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 25.8, sigmaY: 25.8),
        child: Container(
          height: 80,
          width: 160,
          decoration: BoxDecoration(
            color: StyleRepo.blue,
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: [
                Color(0xFFFFFF),
                Color(0x26FFFFFF),
                Color(0x26FFFFFF),
                Color(0xFFFFFF),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              picture,
              const SizedBox(height: 10),
              Text(service,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall!
                      .copyWith(color: StyleRepo.white)),
              Text(
                explain_service,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.white, fontSize: 10),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
