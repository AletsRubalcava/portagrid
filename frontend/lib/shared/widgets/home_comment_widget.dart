import 'package:flutter/cupertino.dart';
import 'package:frontend/shared/widgets/stacked_title.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeCommentWidget extends StatelessWidget {
  const HomeCommentWidget({
    super.key,
    required this.commenter,
    required this.comment,
    required this.photo,
  });

  final String commenter;
  final String comment;
  final String photo;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Color(0xFFE3E3E3),
      ),
      child: Padding(
        padding: EdgeInsetsGeometry.all(10),
        child: Row(
          spacing: 10,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: AspectRatio(
                aspectRatio: 1,
                child: Image.network(
                  photo,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Expanded(
              child: StackedTitle(
                mainText: commenter,
                secondaryText: comment,
                mainStyle: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
                secondaryStyle: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
