part of 'authentication_bloc.dart';

@immutable
abstract class AuthenticationEvent {}

class AuthenticationStatusChanged extends AuthenticationEvent {
  final AuthenticationStatus authenticationStatus;
  final bool isRebuild;
  AuthenticationStatusChanged({required this.authenticationStatus, this.isRebuild = false});
}

class InAppUserAuthenticated extends AuthenticationEvent {
  final String? token;
  final bool isRebuild;

  InAppUserAuthenticated(this.token, [this.isRebuild = true]);
}

class CallLoginEvent extends AuthenticationEvent {}
