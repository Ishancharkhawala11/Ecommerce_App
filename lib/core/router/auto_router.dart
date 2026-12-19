import 'package:auto_route/auto_route.dart';
import 'package:injectable/injectable.dart';

import '../../presentation/auth/splash_view/splash_view.dart';
part 'auto_router.gr.dart';

@AutoRouterConfig()
@lazySingleton
class AutoRouter extends RootStackRouter{

  @override
  RouteType get defaultRouteType => const RouteType.adaptive();

  @override
  // TODO: implement routes
  List<AutoRoute> get routes =>[
    AutoRoute(page: SplashRoute.page,initial: true,),
  ];
 }