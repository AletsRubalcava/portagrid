import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

class GalleryDisplay extends StatelessWidget{
  const GalleryDisplay({super.key, required this.cover, required this.title});

  final Image cover;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: SizedBox(
            width: double.infinity,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: cover,
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: 12),
          child: Text('Modernist Space', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w400),)
        ),
      ],
    );
  }
}