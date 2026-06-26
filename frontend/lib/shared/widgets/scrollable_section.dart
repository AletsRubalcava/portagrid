import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ScrollableSection extends StatelessWidget {
  const ScrollableSection({
    super.key,
    required this.title,
    required this.buttonText,
    required this.display,
    this.titleStyle,
    this.buttonStyle,
  });

  final String title;
  final String buttonText;
  final TextStyle? titleStyle;
  final TextStyle? buttonStyle;
  final List<Widget> display;

  static const double _horizontalPadding = 22.0;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Column(
      spacing: 9,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: _horizontalPadding),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: titleStyle ??
                    GoogleFonts.inter(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
              ),
              Text(
                buttonText,
                style: buttonStyle ??
                    GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 220,
          child: ListView.separated(
            clipBehavior: Clip.none,
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: _horizontalPadding),
            physics: const BouncingScrollPhysics(
              parent: PageScrollPhysics(),
            ),
            itemCount: display.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              return SizedBox(
                width: MediaQuery.of(context).size.width * 0.82,
                child: display[index]
              );
            },
          ),
        ),
      ],
    );
  }
}