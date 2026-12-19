import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:developer' as dev;
class AppBlocObserver extends  BlocObserver{
  @override
  void onCreate(BlocBase<dynamic> bloc) {
    // TODO: implement onCreate
    super.onCreate(bloc);
    dev.log('onCreate --> ${bloc.runtimeType}');
  }
  @override
  void onEvent(Bloc<dynamic, dynamic> bloc, Object? event) {
    // TODO: implement onEvent
    super.onEvent(bloc, event);
    dev.log('onEvent --> ${bloc.runtimeType}, ${event.runtimeType}');
  }
  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    // TODO: implement onChange
    super.onChange(bloc, change);
    dev.log('onChange --> ${bloc.runtimeType}, $change');
  }
  @override
  void onTransition(Bloc<dynamic, dynamic> bloc, Transition<dynamic, dynamic> transition) {
    // TODO: implement onTransition
    super.onTransition(bloc, transition);
    dev.log('onTransition --> ${bloc.runtimeType}, $transition');
  }
  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    // TODO: implement onError
    dev.log('onError --> ${bloc.runtimeType}, $error, $stackTrace');
    super.onError(bloc, error, stackTrace);

  }
  @override
  void onClose(BlocBase<dynamic> bloc) {
    // TODO: implement onClose
    super.onClose(bloc);
    dev.log('onClose --> ${bloc.runtimeType}');
  }
}