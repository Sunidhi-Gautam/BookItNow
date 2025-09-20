import 'package:bookitnow/model/repo/local_user_repository.dart';
import 'package:bookitnow/utils/validators.dart';
// ignore: unused_import
import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';

import 'bloc.dart';
import 'package:bloc/bloc.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  final UserRepository userRepository;

  RegisterBloc({required this.userRepository}) : super(RegisterState.empty()) {
    // Debounce EmailChanged, PasswordChanged, ConfirmPasswordChanged, NameChanged
    on<EmailChanged>(
      (event, emit) => emit(_mapEmailChanged(event)),
      transformer: debounce(const Duration(milliseconds: 300)),
    );
    on<PasswordChanged>(
      (event, emit) => emit(_mapPasswordChanged(event)),
      transformer: debounce(const Duration(milliseconds: 300)),
    );
    on<ConfirmPasswordChanged>(
      (event, emit) => emit(_mapConfirmPasswordChanged(event)),
      transformer: debounce(const Duration(milliseconds: 300)),
    );
    on<NameChanged>(
      (event, emit) => emit(_mapNameChanged(event)),
      transformer: debounce(const Duration(milliseconds: 300)),
    );

    // Other events
    on<Submitted>((event, emit) => _mapFormSubmitted(event, emit));
  }

  // Debounce transformer
  EventTransformer<T> debounce<T>(Duration duration) {
    return (events, mapper) => events.debounceTime(duration).switchMap(mapper);
  }

  RegisterState _mapEmailChanged(EmailChanged event) {
    return state.update(isEmailValid: Validators.isValidEmail(event.email));
  }

  RegisterState _mapPasswordChanged(PasswordChanged event) {
    var isPasswordValid = Validators.isValidPassword(event.password);
    var isMatched = event.password == event.confirmPassword;
    return state.update(
      isPasswordValid: isPasswordValid,
      isConfirmPasswordValid: isMatched,
    );
  }

  RegisterState _mapConfirmPasswordChanged(ConfirmPasswordChanged event) {
    var isConfirmPasswordValid = Validators.isValidPassword(event.confirmPassword);
    var isMatched = event.password == event.confirmPassword;
    return state.update(
      isConfirmPasswordValid: isConfirmPasswordValid && isMatched,
    );
  }

  RegisterState _mapNameChanged(NameChanged event) {
    return state.update(isNameValid: Validators.isValidName(event.name));
  }

  Future<void> _mapFormSubmitted(Submitted event, Emitter<RegisterState> emit) async {
    var isValidEmail = Validators.isValidEmail(event.email);
    var isValidName = event.displayName.isNotEmpty;
    var isValidPassword = Validators.isValidPassword(event.password);
    var isValidConfirmPassword = Validators.isValidPassword(event.confirmPassword);
    var isMatched = event.password == event.confirmPassword;

    var newState = state.update(
      isEmailValid: isValidEmail,
      isNameValid: isValidName,
      isPasswordValid: isValidPassword,
      isConfirmPasswordValid: isValidConfirmPassword && isMatched,
    );

    emit(newState);

    if (newState.isFormValid) {
      emit(RegisterState.loading());
      try {
        await userRepository.signUp(
          email: event.email,
          password: event.password,
          displayName: event.displayName,
        );
        emit(RegisterState.success());
      } catch (_) {
        emit(RegisterState.failure());
      }
    }
  }
}
