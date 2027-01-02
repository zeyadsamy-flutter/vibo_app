import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vibo_app/features/auth/presentation/cubit/session/session_state.dart';

class SessionCubit extends Cubit<SessionState> {
  SessionCubit() : super(const SessionUnknown());

  bool get isAuthenticated => state is SessionAuthenticated;
  bool get isGuest => state is SessionGuest;

  void markAuthenticated() => emit(const SessionAuthenticated());

  void markGuest() => emit(const SessionGuest());

  void markUnknown({bool sessionExpired = false}) =>
      emit(SessionUnknown(sessionExpired: sessionExpired));
}
