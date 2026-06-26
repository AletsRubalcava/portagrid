import 'package:flutter/cupertino.dart';
import 'package:frontend/shared/widgets/photo_display.dart';
import 'package:google_fonts/google_fonts.dart';
import 'stacked_title.dart';

class ProjectDisplay extends StatelessWidget {
  const ProjectDisplay({super.key, required this.cover, required this.title});

  final Image cover;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: PhotoDisplay(cover: cover)
        ),
        Padding(
          padding: EdgeInsets.only(top: 12),
          child: StackedTitle(
            mainText: title,
            secondaryText: '14 Galerías',
            mainStyle: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
            secondaryStyle: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: Color(0xFF6D6D6D),
            ),
          ),
        ),
      ],
    );
  }
}
