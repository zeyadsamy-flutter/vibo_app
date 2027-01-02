import 'package:equatable/equatable.dart';

sealed class SessionState extends Equatable {
  const SessionState();

  @override
  List<Object?> get props => [];
}

final class SessionAuthenticated extends SessionState {
  const SessionAuthenticated();
}

final class SessionGuest extends SessionState {
  const SessionGuest();
}

final class SessionUnknown extends SessionState {
  const SessionUnknown({this.sessionExpired = false});

  final bool sessionExpired;

  @override
  List<Object?> get props => [sessionExpired];
}
