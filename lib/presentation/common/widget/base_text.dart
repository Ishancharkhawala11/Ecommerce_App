import 'package:ecommerce/core/constants/font_constants.dart';
import 'package:ecommerce/core/utils/math_utils.dart';
import 'package:flutter/material.dart';


/// Font family options for [BaseText].
/// - [dmSans]   → body / labels (default, matches the app body font)
/// - [cormorant]→ display / headings (Cormorant Garamond)
enum BaseFontFamily { dmSans, cormorant }

/// App-wide replacement for the [Text] widget (per CLAUDE.md rules).
/// Wraps [Text] with responsive [getFontSize] and the app's Google Fonts so
/// the existing visual design is preserved while centralizing text styling.
class BaseText extends StatelessWidget {
  final String text;
  final double fontSize;
  final bool isUpperCase;
  final bool showFullDescription;
  final TextAlign textAlign;
  final FontWeight? fontWeight;
  final TextStyle? style;
  final TextOverflow? overflow;
  final Color? textColor;
  final double? letterSpacing;
  final TextDecoration? textDecoration;
  final int? maxLines;
  final BaseFontFamily fontFamily;
  final double? lineHeight;
  final List<Shadow>? shadows;

  const BaseText(
      this.text, {
        super.key,
        this.textAlign = TextAlign.start,
        this.style,
        this.overflow = TextOverflow.ellipsis,
        this.textColor,
        this.textDecoration = TextDecoration.none,
        this.fontSize = 16,
        this.isUpperCase = false,
        this.fontWeight,
        this.letterSpacing,
        this.maxLines = 5,
        this.fontFamily = BaseFontFamily.dmSans,
        this.lineHeight,
        this.shadows,
        this.showFullDescription = false,
      });

  TextStyle _resolveStyle() {
    final base = TextStyle(
      height: lineHeight,
      shadows: shadows,
      // color: textColor ?? AppColors.textPrimary,
      decoration: textDecoration,
      decorationColor: textColor,
      fontSize: getFontSize(fontSize),
      letterSpacing: letterSpacing,
      fontWeight: fontWeight ?? FontWeight.w400,
    );
    switch (fontFamily) {
      case BaseFontFamily.cormorant:
        return base.copyWith(fontFamily: FontConstants.dmSans);
      case BaseFontFamily.dmSans:
        return base.copyWith(fontFamily: FontConstants.dmSans);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      isUpperCase ? text.toUpperCase() : text,
      textAlign: textAlign,
      textScaler: const TextScaler.linear(1),
      overflow: showFullDescription ? null : overflow,
      maxLines: showFullDescription ? null : maxLines,
      style: style ?? _resolveStyle(),
    );
  }
}