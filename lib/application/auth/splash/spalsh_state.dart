part of 'spalsh_bloc.dart';

@freezed
abstract class SpalshState with _$SpalshState {
  const factory SpalshState({
    @Default(false) bool isLoading,
})=_SpashState;
  factory SpalshState.initial() => SpalshState(
    isLoading : false,
  );
}
