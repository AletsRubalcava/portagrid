import 'package:flutter/material.dart';
import 'package:frontend/shared/widgets/photo_display.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../shared/widgets/header.dart';
import '../../shared/widgets/stacked_title.dart';
import '../../shared/widgets/scrollable_section.dart';
import '../../shared/widgets/project_display.dart';
import '../../shared/widgets/gallery_display.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: const Header(),
      ),
      body: Column(
        spacing: 20,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsetsGeometry.only(top: 23, left: 22, right: 22),
            child: StackedTitle(
              mainText: 'Hola, Alex',
              secondaryText: 'Tu workspace está listo',
              mainStyle: GoogleFonts.inter(
                fontWeight: FontWeight.w600,
                fontSize: 24,
              ),
              secondaryStyle: GoogleFonts.inter(
                fontWeight: FontWeight.w400,
                fontSize: 16,
              ),
            ),
          ),
          ScrollableSection(
            title: 'Mis Proyectos',
            buttonText: 'Ver todo',
            display: [
              PhotoDisplay(cover: Image.network('https://images.pexels.com/photos/33211798/pexels-photo-33211798.jpeg', fit: BoxFit.cover))
            ],
          ),
          ScrollableSection(
            title: 'Mis Galerías',
            buttonText: 'Ver todo',
            display: [
              GalleryDisplay(
                cover: Image.network(
                  'https://images.pexels.com/photos/33211798/pexels-photo-33211798.jpeg',
                ),
                title: 'Campaña Primavera 2026',
              ),
            ],
          ),
        ],
      ),
    );
  }
}
