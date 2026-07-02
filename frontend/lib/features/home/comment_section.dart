import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../l10n/app_localizations.dart';
import 'home_comment_widget.dart';

class CommentSection extends StatelessWidget {
  const CommentSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 9,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 22, top: 15, right: 22),
          child: Text(
            AppLocalizations.of(context)!.commentSectionTitle,
            style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w600),
          ),
        ),
        Column(
          spacing: 15,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 22),
              child: SizedBox(
                height: 82,
                width: double.infinity,
                child: HomeCommentWidget(
                  commenter: 'Carlos M.',
                  comment: 'La iluminación me parece muy buena aquí',
                  photo:
                  'https://images.pexels.com/photos/33211798/pexels-photo-33211798.jpeg',
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 22),
              child: SizedBox(
                height: 82,
                width: double.infinity,
                child: HomeCommentWidget(
                  commenter: 'Elena R.',
                  comment: '¡Perfecto! Ahora si el encuadre me pparece perfecto',
                  photo:
                  'https://images.pexels.com/photos/31619132/pexels-photo-31619132.jpeg',
                ),
              ),
            ),
          ]
        )
      ],
    );
  }
}
