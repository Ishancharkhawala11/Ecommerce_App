// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Size size =
    WidgetsBinding.instance.window.physicalSize /
        WidgetsBinding.instance.window.devicePixelRatio;

/// Sets padding/margin (left & right) and width according to the viewport width.
double getHorizontalSize(double px) {
  return px * (size.width / 375);
}

/// Sets padding/margin (top & bottom) and height according to the viewport height.
double getVerticalSize(double px) {
  num statusBar = MediaQueryData.fromView(
    WidgetsBinding.instance.window,
  ).viewPadding.top;
  num screenHeight = size.height - statusBar;
  return px * (screenHeight / 812);
}

bool isFullScreenDevice(BuildContext context) {
  return MediaQueryData.fromView(View.of(context)).viewPadding.bottom != 0;
}

/// Sets text font size responsively according to the viewport.
double getFontSize(double px) {
  return px.sp;
}

/// Returns the smallest of the responsive height/width for the given px
/// (used for widths, heights, radii, icon sizes, padding values).
double getSize(double px) {
  var height = getVerticalSize(px);
  var width = getHorizontalSize(px);
  if (height < width) {
    return height.toInt().toDouble();
  } else {
    return width.toInt().toDouble();
  }
}