part of 'profile_bloc.dart';

abstract class ProfileEvent {}

class LoadStatesEvent extends ProfileEvent {}
class GetLocationEvent extends ProfileEvent {}
class SaveProfileEvent extends ProfileEvent {
  final UserModel user;
  SaveProfileEvent(this.user);
}
