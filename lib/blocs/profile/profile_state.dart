part of 'profile_bloc.dart';

abstract class ProfileState {}

class ProfileInitial extends ProfileState {}
class ProfileLoading extends ProfileState {}
class StatesLoaded extends ProfileState {
  final Map<String, dynamic> data;
  StatesLoaded(this.data);
}
class LocationLoaded extends ProfileState {
  final double latitude;
  final double longitude;
  LocationLoaded({required this.latitude, required this.longitude});
}
class ProfileSaving extends ProfileState {}
class ProfileSaved extends ProfileState {
  final UserModel user;
  ProfileSaved(this.user);
}
class ProfileFailure extends ProfileState {
  final String message;
  ProfileFailure(this.message);
}
