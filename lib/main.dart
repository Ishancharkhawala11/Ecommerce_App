import 'dart:async';

import 'package:ecommerce/core/router/auto_router.dart';
import 'package:ecommerce/bloc_observer.dart';
import 'package:ecommerce/injection.dart';
import 'package:ecommerce/presentation/common/widget/app_widget.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runZonedGuarded<Future<void>>(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      // await dotenv.load(fileName: '.env');
      Bloc.observer = AppBlocObserver();

      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarBrightness: Brightness.light,
          statusBarIconBrightness: Brightness.dark,
        ),
      );

      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitDown,
        DeviceOrientation.portraitUp,
      ]);
      configureInjection();
      runApp(
          ScreenUtilInit(
            ensureScreenSize: true,
            child: EcommerceApp(),
          )
         );
    },
    (error, stack) {
      debugPrint('error --------->> $error');
      debugPrint('stack --------->> $stack');
    },
  );
}


