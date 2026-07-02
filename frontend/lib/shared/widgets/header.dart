import 'package:flutter/material.dart';
import 'package:frontend/constants/app_images.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../l10n/app_localizations.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      height: 80,
      width: width,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(20),
            blurRadius: 3,
            spreadRadius: 1,
            offset: Offset(0, 2), // x, y
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.only(left: 24, right: 24, top: 25),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            AppLocalizations.of(context)!.appTitle.toUpperCase(),
            style: GoogleFonts.inter(
              fontSize: 24,
              fontWeight: FontWeight.w900,
              color:Theme.of(context).colorScheme.primary,
            ),
          ),
          CircleAvatar(radius: 20, backgroundImage: NetworkImage(AppImages.defaultUserProfilePicture),),
        ],
      ),
      ),
    );
  }
}
