import 'package:instagram_clone/state/auth/models/auth_result.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:instagram_clone/typedef/user_id.dart';

part 'auth_state.freezed.dart';

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    required AuthResult? result,
    required bool isLoading,
    required UserId? userId,
  }) = _AuthState;

  const AuthState._();

  factory AuthState.unknown() => const AuthState(
    result: null,
    isLoading: false,
    userId: null,
  );

}

