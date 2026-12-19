import 'package:ecommerce/core/constants/color_constants.dart';
import 'package:ecommerce/core/router/auto_router.dart';
import 'package:ecommerce/injection.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_easyloading/flutter_easyloading.dart';

class EcommerceApp extends StatelessWidget {
  const EcommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: getIt<AutoRouter>().config(),
      debugShowCheckedModeBanner: false,
     builder:  EasyLoading.init(
       builder: ( context,Widget? child){
         return Container(
           color: ColorConstants.backgroundColor,
           child: child ?? SizedBox(),
         );
       },
     ),
    );
  }
}
