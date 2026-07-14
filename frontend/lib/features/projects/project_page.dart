import 'package:flutter/cupertino.dart';
import 'package:frontend/shared/widgets/new_display_v2.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/photo_display.dart';
import '../../shared/widgets/stacked_title.dart';

class ProjectPage extends StatelessWidget {
  const ProjectPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
      padding: EdgeInsetsGeometry.only(bottom: 100, left: 22, right: 22, top: 23),
      child: Column(
        spacing: 20,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StackedTitle(
              mainText: AppLocalizations.of(context)!.projectSectionTitle,
              secondaryText: AppLocalizations.of(context)!.projectSectionGalleryNumber('4'),
              secondaryStyle: GoogleFonts.inter(
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                  color: Color(0xFF6D6D6D)
              ),
            ),
          SizedBox(
            width: double.infinity,
            height: 112,
            child: NewDisplayV2(title: AppLocalizations.of(context)!.newProject,),
          ),
          SizedBox(
            width: double.infinity,
            height: 250,
            child: PhotoDisplay(
              cover: Image.network(
                'https://images.pexels.com/photos/33211798/pexels-photo-33211798.jpeg',
                fit: BoxFit.cover,
              ),
              title: 'Campaña Primavera 2026',
              subtitle: '14 Galerías',
              category: 'Nature',
            ),
          ),
          SizedBox(
            width: double.infinity,
            height: 250,
            child: PhotoDisplay(
              cover: Image.network(
                'https://images.pexels.com/photos/31619132/pexels-photo-31619132.jpeg',
                fit: BoxFit.cover,
              ),
              title: 'Arquitectura Europea 2025',
              subtitle: '6 Galerías',
              category: 'Architecture',
            ),
          ),
        ],
      ),
      )
    );
  }
}
