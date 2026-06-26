import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

class PhotoDisplay extends StatelessWidget {
  const PhotoDisplay({
    super.key,
    required this.cover,
    this.height,
    this.width,
    this.title,
    this.subtitle,
    this.titleStyle,
    this.subtitleStyle,
  });

  final Image cover;
  final double? height;
  final double? width;
  final String? title;
  final String? subtitle;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? double.infinity,
      width: width ?? double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
              child: ClipRRect(borderRadius: BorderRadius.circular(12), child: cover),
          ),
          if (title != null)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(
                title!,
                style:
                    titleStyle ??
                    GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
              ),
            ),
          if (subtitle != null)
            Text(
              subtitle!,
              style:
                  subtitleStyle ??
                  GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF6D6D6D),
                  ),
            ),
        ],
      ),
    );
  }
}
