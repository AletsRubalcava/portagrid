import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

class PhotoDisplayV2 extends StatelessWidget {
  const PhotoDisplayV2({
    super.key,
    required this.cover,
    this.title,
    this.subtitle,
    this.titleStyle,
    this.subtitleStyle,
  });

  final Image cover;
  final String? title;
  final String? subtitle;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;

  @override
  Widget build(BuildContext context) {
    return Stack(
          children: [
            SizedBox(
              width: double.infinity,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: cover,
              ),
            ),
            if (title != null)
              Positioned(
                left: 11,
                right: 11,
                bottom: 11,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    title!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style:
                    titleStyle ??
                        GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w400),
                  ),
                ),
              )
          ]
    );
  }
}
