import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:bloc_clean_coding/repository/auth/login_repository.dart';
import 'package:bloc_clean_coding/services/session_manager/session_controller.dart';
import 'package:bloc_clean_coding/utils/enums.dart';
import 'package:flutter/foundation.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginRepository loginRepository;

  LoginBloc({required this.loginRepository}) : super(const LoginState()) {
    on<EmailChanged>(_emailChanged);
    on<EmailUnfocused>(_emailUnfocused);
    on<PasswordChanged>(_passwordChanged);
    on<PasswordUnfocused>(_passwordUnfocused);
    on<LoginApiEvent>(_loginButtonEvent);
  }

  FutureOr<void> _emailChanged(EmailChanged event, Emitter<LoginState> emit) {
    emit(state.copyWith(email: event.email));
  }

  FutureOr<void> _emailUnfocused(
      EmailUnfocused event, Emitter<LoginState> emit) {}

  FutureOr<void> _passwordChanged(
      PasswordChanged event, Emitter<LoginState> emit) {
    emit(state.copyWith(password: event.password));
  }

  FutureOr<void> _passwordUnfocused(
      PasswordUnfocused event, Emitter<LoginState> emit) {}

  FutureOr<void> _loginButtonEvent(
      LoginApiEvent event, Emitter<LoginState> emit) async {
    Map data = {
      "email": state.email,
      "password": state.password,
    };
    if (kDebugMode) {
      print("final data==> $data");
    }
    emit(state.copyWith(postApiStatus: PostApiStatus.loading));
    await loginRepository.loginApi(data).then((value) async {
      if (value.error.isNotEmpty) {
        emit(state.copyWith(
            message: value.error.toString(),
            postApiStatus: PostApiStatus.error));
      } else {
        await SessionController().saveUser(value);
        await SessionController().getUser();
        emit(state.copyWith(
            message: "Login successfull",
            postApiStatus: PostApiStatus.success));
      }
    }).onError((error, stackTrace) {
      emit(state.copyWith(
          message: error.toString(), postApiStatus: PostApiStatus.error));
    });
  }
}
