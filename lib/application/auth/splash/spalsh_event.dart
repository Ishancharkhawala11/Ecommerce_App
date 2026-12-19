part of 'spalsh_bloc.dart';

@freezed
abstract class SpalshEvent with _$SpalshEvent {
  const factory SpalshEvent.started() = _Started;
}
