import 'package:ecommerce/core/utils/math_utils.dart';
import 'package:material_ui/material_ui.dart';



/// Horizontal spacer (replaces `SizedBox(width: ...)` per CLAUDE.md rules).
Widget horizontalSpace(double width) {
  return SizedBox(width: getSize(width));
}

/// Vertical spacer (replaces `SizedBox(height: ...)` per CLAUDE.md rules).
Widget verticalSpace(double height) {
  return SizedBox(height: getSize(height));
}