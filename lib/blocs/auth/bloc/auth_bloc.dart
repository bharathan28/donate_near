import 'package:donate_near_frontend/models/user_model.dart';
import 'package:donate_near_frontend/repositories/mock_repo.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final MockRepository repo;
  AuthBloc(this.repo) : super(AuthInitial()) {
    on<SendOtpEvent>((e, emit) async {
      emit(AuthLoading());
      final ok = await repo.sendOtp(e.phone);
      if (ok) emit(OtpSent(phone: e.phone));
      else emit(AuthFailure('Failed to send OTP'));
    });

    on<VerifyOtpEvent>((e, emit) async {
      emit(AuthLoading());
      try {
        final user = await repo.verifyOtp(e.phone, e.otp);
        emit(Authenticated(user: user));
      } catch (ex) {
        emit(AuthFailure('OTP verify failed'));
      }
    });

    on<LogoutEvent>((e, emit) {
      emit(AuthInitial());
    });
  }
}
