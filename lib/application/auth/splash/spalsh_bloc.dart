import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'spalsh_event.dart';
part 'spalsh_state.dart';
part 'spalsh_bloc.freezed.dart';

@injectable
class SpalshBloc extends Bloc<SpalshEvent, SpalshState> {
  SpalshBloc() : super( SpalshState.initial()) {
   on<_Started>(onStarted);
  }
  Future<void> onStarted(_Started event,Emitter<SpalshState> emit)async {
    emit(state.copyWith(
        isLoading: true
    ));
    await Future.delayed(Duration(milliseconds: 500));
    emit(state.copyWith(
      isLoading: false
    ));
  }
}
