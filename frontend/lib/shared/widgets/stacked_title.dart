import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

class StackedTitle extends StatelessWidget {
  const StackedTitle({
    super.key,
    required this.mainText,
    required this.secondaryText,
    this.mainStyle,
    this.secondaryStyle,
  });

  final String mainText;
  final String? secondaryText;

  final TextStyle? mainStyle;
  final TextStyle? secondaryStyle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          mainText,

          style: mainStyle ??
              GoogleFonts.inter(
                fontSize: 24,
                height: null,
                fontWeight: FontWeight.w600,
              ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (secondaryText != null) Text(
          secondaryText!,
          style: secondaryStyle ??
              GoogleFonts.inter(
                fontSize: 16,
                height: null
              ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
