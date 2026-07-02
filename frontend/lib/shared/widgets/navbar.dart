import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Navbar extends StatelessWidget{
  const Navbar({super.key});

  @override
  Widget build(BuildContext context) {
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
              SvgPicture.asset('assets/icons/home.svg', colorFilter: ColorFilter.mode(Colors.black, BlendMode.srcIn), height: 30,),
              SvgPicture.asset('assets/icons/folder.svg', colorFilter: ColorFilter.mode(Colors.black, BlendMode.srcIn), height: 30,),
              SvgPicture.asset('assets/icons/add_box.svg', colorFilter: ColorFilter.mode(Colors.black, BlendMode.srcIn), height: 30,),
              SvgPicture.asset('assets/icons/grid_view.svg', colorFilter: ColorFilter.mode(Colors.black, BlendMode.srcIn), height: 30,),
              SvgPicture.asset('assets/icons/person.svg', colorFilter: ColorFilter.mode(Colors.black, BlendMode.srcIn), height: 30,),

              ]
          ),
        ),
      ),
    );
  }
}