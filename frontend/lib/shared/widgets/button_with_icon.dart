import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:frontend/shared/widgets/stacked_title.dart';
import 'package:google_fonts/google_fonts.dart';

class MediaButton extends StatelessWidget {
  const MediaButton({
    super.key,
    required this.icon,
    required this.title,
    this.color,
    this.subtitle,
    this.titleStyle,
    this.subtitleStyle,
  });

  final String icon;
  final String title;
  final Color? color;
  final String? subtitle;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color ?? Theme.of(context).colorScheme.primary.withAlpha(100),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 25,
              backgroundColor: Colors.white,
              child: SvgPicture.asset(
                icon,
                height: 35,
                colorFilter: ColorFilter.mode(Colors.black, BlendMode.srcIn),
              ),
            ),
            StackedTitle(
              mainText: title,
              secondaryText: subtitle,
              mainStyle: titleStyle ?? GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600),
              secondaryStyle: subtitleStyle ?? GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w400),
            ),
          ],
        ),
      ),
    );
  }
}
