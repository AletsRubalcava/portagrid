import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/new_display_v2.dart';
import '../../shared/widgets/photo_display.dart';
import '../../shared/widgets/stacked_title.dart';

class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        // Padding general
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(22, 23, 22, 0),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              StackedTitle(
                mainText: AppLocalizations.of(context)!.gallerySectionTitle,
                secondaryText: AppLocalizations.of(context)!
                    .gallerySectionGalleryNumber('18'),
                secondaryStyle: GoogleFonts.inter(
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                  color: const Color(0xFF6D6D6D),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 112,
                width: double.infinity,
                child: NewDisplayV2(
                  title: AppLocalizations.of(context)!.newGallery,
                ),
              ),
              const SizedBox(height: 20),
            ]),
          ),
        ),
        // Grid
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(22, 0, 22, 100),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
                  (context, index) {
                return PhotoDisplay(
                  cover: Image.network(
                    'https://images.pexels.com/photos/15261593/pexels-photo-15261593.jpeg',
                    fit: BoxFit.cover,
                  ),
                  title: 'Modernist Space',
                  category: 'Architecture',
                );
              },
              childCount: 6,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 15,
              childAspectRatio: 3/4,
            ),
          ),
        ),
      ],
    );
  }
}