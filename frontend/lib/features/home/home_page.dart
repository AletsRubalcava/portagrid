import 'package:flutter/material.dart';
import 'package:frontend/shared/widgets/button_with_icon.dart';
import 'package:frontend/shared/widgets/home_comment_widget.dart';
import 'package:frontend/shared/widgets/photo_display.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../shared/widgets/comment_section.dart';
import '../../shared/widgets/header.dart';
import '../../shared/widgets/stacked_title.dart';
import '../../shared/widgets/scrollable_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: const Header(),
      ),
      body: SingleChildScrollView(
        child: Column(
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
                PhotoDisplay(
                  cover: Image.network(
                    'https://images.pexels.com/photos/33211798/pexels-photo-33211798.jpeg',
                    fit: BoxFit.cover,
                  ),
                  title: 'Campaña Primavera 2026',
                  subtitle: '14 Galerías',
                ),
                PhotoDisplay(
                  cover: Image.network(
                    'https://images.pexels.com/photos/31619132/pexels-photo-31619132.jpeg',
                    fit: BoxFit.cover,
                  ),
                  title: 'Arquitecture Europea 2025',
                  subtitle: '6 Galerías',
                  category: 'Architecture',
                ),
              ],
            ),
            ScrollableSection(
              title: 'Mis Galerías',
              buttonText: 'Ver todo',
              cardWidth: 160,
              display: [
                PhotoDisplay(
                  cover: Image.network(
                    'https://images.pexels.com/photos/15261593/pexels-photo-15261593.jpeg',
                    fit: BoxFit.cover,
                  ),
                  title: 'Modernist Space',
                  category: 'Architecture',
                ),
                PhotoDisplay(
                  cover: Image.network(
                    'https://images.pexels.com/photos/13700883/pexels-photo-13700883.jpeg',
                    fit: BoxFit.cover,
                  ),
                  title: 'Golden Valley',
                  category: 'Landscape',
                ),
                PhotoDisplay(
                  cover: Image.network(
                    'https://images.pexels.com/photos/16567828/pexels-photo-16567828.png',
                    fit: BoxFit.cover,
                  ),
                  title: 'Night City',
                  category: 'Night',
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.only(left: 22, top: 15, right: 22),
              child: SizedBox(
                height: 175,
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  spacing: 16,
                  children: [
                    Expanded(
                      child: MediaButton(
                        icon: 'assets/icons/folder.svg',
                        title: 'Archivo Global',
                        subtitle: 'Todos tus archivos',
                      ),
                    ),
                    Expanded(
                      child: MediaButton(
                        icon: 'assets/icons/personal_gallery.svg',
                        title: 'Galería de Perfil',
                        subtitle: 'Tu galería personal',
                        color: Color(0xFFD9D9D9),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            CommentSection(),
          ],
        ),
      ),
    );
  }
}
