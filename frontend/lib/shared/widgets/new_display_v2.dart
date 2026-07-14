import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:frontend/constants/app_icons.dart';
import 'package:google_fonts/google_fonts.dart';

class NewDisplayV2 extends StatelessWidget{
  const NewDisplayV2({super.key, this.title, this.titleStyle});

  final String? title;
  final TextStyle? titleStyle;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(AppIcons.addBox, height: 40, colorFilter: ColorFilter.mode(Colors.black, BlendMode.srcIn),),
            if (title != null) Text(title!, style: titleStyle ?? GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w400),)
          ],
        ),
    );
  }
}