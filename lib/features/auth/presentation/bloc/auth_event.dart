import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class SignInSubmittedEvent extends AuthEvent {
  final String username;
  final String password;
  final bool rememberMe;

  const SignInSubmittedEvent({
    required this.username,
    required this.password,
    this.rememberMe = false,
  });

  @override
  List<Object?> get props => [username, password, rememberMe];
}

class SignOutRequestedEvent extends AuthEvent {}
