import 'package:ecommerce/core/constants/png_constants.dart';
import 'package:ecommerce/core/utils/math_utils.dart';
import 'package:flutter/widgets.dart';

class SplashLogo extends StatelessWidget {
  const SplashLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(PngConstants.appLogo,width: getSize(134),height: getSize(134),);
  }
}
