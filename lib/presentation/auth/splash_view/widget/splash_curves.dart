import 'package:ecommerce/core/constants/png_constants.dart';

import 'package:flutter/widgets.dart';

class SplashCurves extends StatelessWidget {
  final double gap;
  const SplashCurves({super.key, required this.gap});
  static List<String> images = [
    PngConstants.splashCurve1,
    PngConstants.splashCurve2,
    PngConstants.splashCurve3,
    PngConstants.splashCurve4,
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // verticalSpace(50),
        for (int i = 0; i < images.length; i++) ...[
          Positioned(
            top: i * gap,
            left: 0,
            right: 0,
            child: Image.asset(
              images[i],
              width: double.infinity,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ],
    );
  }
}
