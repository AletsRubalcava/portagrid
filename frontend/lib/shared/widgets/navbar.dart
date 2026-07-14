import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../constants/app_icons.dart';

class Navbar extends StatelessWidget {
  const Navbar({super.key, required this.currentPage, required this.onTap});

  final int currentPage;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {

    String home = AppIcons.home;
    String folder = AppIcons.folder;
    String addBox = AppIcons.addBox;
    String gridView = AppIcons.gridView;
    String person = AppIcons.person;

    if(currentPage == 0) {
      home = AppIcons.homeBold;
    } else if (currentPage == 1) {
      folder = AppIcons.folerBold;
    } else if (currentPage == 2) {
      addBox = AppIcons.addBoxBold;
    } else if (currentPage == 3) {
      gridView = AppIcons.gridViewBold;
    } else if (currentPage == 4) {
      person = AppIcons.personBold;
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(100),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              GestureDetector(
                onTap: () => onTap(0),
                child: SvgPicture.asset(home, colorFilter: ColorFilter.mode(Colors.black, BlendMode.srcIn), height: 30,)
              ),
              GestureDetector(
                onTap: () => onTap(1),
                child: SvgPicture.asset(folder, colorFilter: ColorFilter.mode(Colors.black, BlendMode.srcIn), height: 30,)
              ),
              GestureDetector(
                  onTap: () => onTap(2),
                  child: SvgPicture.asset(addBox, colorFilter: ColorFilter.mode(Colors.black, BlendMode.srcIn), height: 30,)
              ),
              GestureDetector(
                  onTap: () => onTap(3),
                  child: SvgPicture.asset(gridView, colorFilter: ColorFilter.mode(Colors.black, BlendMode.srcIn), height: 30,)
              ),
              GestureDetector(
                  onTap: () => onTap(4),
                  child: SvgPicture.asset(person, colorFilter: ColorFilter.mode(Colors.black, BlendMode.srcIn), height: 30,)
              ),
              ]
          ),
        ),
      ),
    );
  }
}