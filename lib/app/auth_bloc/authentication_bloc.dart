import 'package:bloc/bloc.dart';
import 'package:bookitnow/app/auth_bloc/bloc.dart';
import 'package:bookitnow/model/db/db.dart';
import 'package:bookitnow/model/repo/local_user_repository.dart';
import 'package:bookitnow/model/db/db_helper.dart';

class AuthenticationBloc extends Bloc<AuthenticationEvent, AuthenticationState> {
  final UserRepository userRepository;

  AuthenticationBloc({required this.userRepository}) : super(Uninitialized()) {
    on<AppStarted>(_onAppStarted);
    on<LoggedIn>(_onLoggedIn);
    on<LoggedOut>(_onLoggedOut);
  }

  Future<void> _onAppStarted(
      AppStarted event, Emitter<AuthenticationState> emit) async {
    try {
      final isSignedIn = await userRepository.isSignedIn;

      // init db
      await DbHelper.init();

      // splash delay
      await Future.delayed(const Duration(seconds: 2));

      if (isSignedIn) {
        final name = await userRepository.getUser();
        emit(Authenticated(name!));
      } else {
        emit(Unauthenticated());
      }
    } catch (_) {
      emit(Unauthenticated());
    }
  }

  Future<void> _onLoggedIn(
      LoggedIn event, Emitter<AuthenticationState> emit) async {
    final name = await userRepository.getUser();
    emit(Authenticated(name!));
  }

  Future<void> _onLoggedOut(
      LoggedOut event, Emitter<AuthenticationState> emit) async {
    await userRepository.signOut();
    emit(Unauthenticated());
  }
}
