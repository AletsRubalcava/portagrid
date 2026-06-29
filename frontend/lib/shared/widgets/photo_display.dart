import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

import 'category_widget.dart';

class PhotoDisplay extends StatelessWidget {
  const PhotoDisplay({
    super.key,
    required this.cover,
    this.title,
    this.subtitle,
    this.category,
    this.titleStyle,
    this.subtitleStyle,
  });

  final Image cover;
  final String? title;
  final String? subtitle;
  final String? category;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Stack(
            children: [
              SizedBox(
                width: double.infinity,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: cover,
                ),
              ),
              if (category != null)
                Positioned(
                  left: 11,
                  right: 11,
                  bottom: 11,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: CategoryWidget(
                      text: category!,
                    ),
                  ),
                )
            ],
          ),
        ),
        if (title != null)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text(
              title!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style:
                  titleStyle ??
                  GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w400),
            ),
          ),
        if (subtitle != null)
          Text(
            subtitle ?? '',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style:
                subtitleStyle ??
                GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF6D6D6D),
                ),
          ),
      ],
    );
  }
}
