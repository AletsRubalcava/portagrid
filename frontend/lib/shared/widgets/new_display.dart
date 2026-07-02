import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class NewDisplay extends StatelessWidget {
  const NewDisplay({super.key, this.title, this.subtitle, this.titleStyle});

  final String? title;
  final String? subtitle;
  final TextStyle? titleStyle;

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
                child: DottedBorder(
                    options: RoundedRectDottedBorderOptions(
                      radius: const Radius.circular(12),
                      dashPattern: [6, 2], // 8 px de línea, 4 px de espacio
                      color: Colors.grey.withAlpha(128),
                      strokeWidth: 2,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                      decoration: BoxDecoration(color: Color(0xFFE3E3E3)),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset('assets/icons/add_box.svg', height: 40, colorFilter: ColorFilter.mode(Colors.grey, BlendMode.srcIn),),
                            ],
                          ),
                        ),
                    ),
                  ),
                ),
              ),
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
        if (subtitle != null) Text(
          subtitle!,
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: const Color(0xFF6D6D6D),
          ),
        ),
      ],
    );
  }
}
