import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jerdesh_moscow/bloc/auth_event.dart';
import 'package:jerdesh_moscow/bloc/auth_state.dart';
import 'package:jerdesh_moscow/repository/auth_repository.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthState()) {
    on<AuthRequestOtp>(_requestOtp);
    on<AuthVerifyOtp>(_verifyOtp);
    on<AuthRegisterpasswordEvent>(_register);
    on<AuthLoginpasswordEvent>(_loginpassword);
  }
  AuthRepository authRepository = AuthRepository();

  _requestOtp(AuthRequestOtp event, emit) async {
    await authRepository.sendOtpViaWhatsapp(event.phoneNumber);
  }

  _verifyOtp(AuthVerifyOtp event, emit) async {
    emit(state.copyWith());
    await authRepository.verifyOtp(event.phoneNumber, event.otp);
    emit(AuthState(registerUserModel: state.registerUserModel));
  }

  _register(AuthRegisterpasswordEvent event, emit) async {
    var success = await authRepository.registerPassword(event.registerUserModel);
      emit(state.copyWith(success: success));
  }

  _loginpassword(AuthLoginpasswordEvent event, emit) async {
    await authRepository.loginPassword(event.phoneNumber, event.password);
  }
}
