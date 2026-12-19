import 'package:auto_route/auto_route.dart';
import 'package:ecommerce/core/constants/color_constants.dart';
import 'package:ecommerce/core/utils/math_utils.dart';
import 'package:ecommerce/injection.dart';
import 'package:ecommerce/presentation/auth/splash_view/widget/splash_curves.dart';
import 'package:ecommerce/presentation/auth/splash_view/widget/splash_logo.dart';
import 'package:ecommerce/presentation/common/widget/base_scaffold.dart';
import 'package:ecommerce/presentation/common/widget/base_text.dart';
import 'package:ecommerce/presentation/common/widget/gap.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../application/auth/splash/spalsh_bloc.dart';

@RoutePage(name: "SplashRoute")
class SplashView extends StatelessWidget implements AutoRouteWrapper{
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      backgroundColor: ColorConstants.primary,
       body: Stack(
         // alignment: Alignment.center,
         children: [
           // verticalSpace(30),
           Positioned.fill(
               top: getSize(70),
               child: SplashCurves(gap: 40)),
           Center(
             child: SplashLogo(),
           )
         ],
       ),
    );
  }

  @override
  Widget wrappedRoute(BuildContext context) {
    // TODO: implement wrappedRoute
   return  BlocProvider(create:(context)=> getIt<SpalshBloc>(),child: this,);
    // return this;
  }
}
