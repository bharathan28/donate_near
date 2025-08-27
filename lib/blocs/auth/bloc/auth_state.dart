part of 'auth_bloc.dart';

abstract class AuthState extends Equatable {
  @override List<Object?> get props => [];
}

class AuthInitial extends AuthState {}
class AuthLoading extends AuthState {}
class OtpSent extends AuthState {
  final String phone;
  OtpSent({required this.phone});
  @override List<Object?> get props => [phone];
}
class Authenticated extends AuthState {
  final UserModel user;
  Authenticated({required this.user});
  @override List<Object?> get props => [user];
}
class AuthFailure extends AuthState {
  final String message;
  AuthFailure(this.message);
  @override List<Object?> get props => [message];
}
