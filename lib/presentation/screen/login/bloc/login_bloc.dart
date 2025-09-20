import 'package:bookitnow/model/repo/local_user_repository.dart';
import 'package:bookitnow/presentation/screen/login/bloc/bloc.dart';
import 'package:bloc/bloc.dart';
import 'package:bookitnow/utils/validators.dart';
// ignore: unused_import
import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final UserRepository userRepository;

  LoginBloc({required this.userRepository}) : super(LoginState.empty()) {
    // Debounced input events
    on<LoginEmailChanged>(
      (event, emit) => emit(_mapLoginEmailChanged(event.email)),
      transformer: debounce(const Duration(milliseconds: 300)),
    );

    on<LoginPasswordChanged>(
      (event, emit) => emit(_mapLoginPasswordChanged(event.password)),
      transformer: debounce(const Duration(milliseconds: 300)),
    );

    // Submit event
    on<LoginSubmitEmailPasswordEvent>(
      (event, emit) => _mapLoginSubmitEmailPasswordEventToState(
          event.email, event.password, emit),
    );
  }

  // Debounce transformer
  EventTransformer<T> debounce<T>(Duration duration) {
    return (events, mapper) => events.debounceTime(duration).switchMap(mapper);
  }

  // Mapping methods
  LoginState _mapLoginEmailChanged(String email) {
    return state.update(isEmailValid: Validators.isValidEmail(email));
  }

  LoginState _mapLoginPasswordChanged(String password) {
    return state.update(isPasswordValid: Validators.isValidPassword(password));
  }

  Future<void> _mapLoginSubmitEmailPasswordEventToState(
      String email, String password, Emitter<LoginState> emit) async {
    try {
      emit(LoginState.loading());

      await userRepository.signInWithCredentials(email, password);
      bool isSignedIn = await userRepository.isSignedIn;

      if (isSignedIn) {
        emit(LoginState.success());
      } else {
        emit(LoginState.failure());
      }
    } catch (_) {
      emit(LoginState.failure());
    }
  }
}
