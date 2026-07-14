import 'package:flutter/material.dart';
import 'package:frontend/features/galleries/gallery_page.dart';
import 'package:frontend/features/home/home_page.dart';
import 'package:frontend/features/projects/project_page.dart';
import 'package:frontend/shared/widgets/header.dart';
import 'package:frontend/shared/widgets/navbar.dart';

class AppPagesScroll extends StatefulWidget {
  const AppPagesScroll({super.key});

  @override
  State<AppPagesScroll> createState() => _AppPagesScrollState();
}

class _AppPagesScrollState extends State<AppPagesScroll> {
  int currentPage = 0;
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: const Header(),
      ),
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                currentPage = index;
              });
            },
            children: [
              HomePage(),
              ProjectPage(),
              Card(color: Colors.green),
              GalleryPage(),
              Card(color: Colors.blue),
            ],
          ),
          Positioned(
            left: 22,
            right: 22,
            bottom: 24,
            child: SizedBox(
              height: 55,
              child: Navbar(
                currentPage: currentPage,
                onTap: (index) {
                  _pageController.jumpToPage(index);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
