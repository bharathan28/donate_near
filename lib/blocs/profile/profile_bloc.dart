import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repositories/mock_repo.dart';
import '../../models/user_model.dart';
import 'package:geolocator/geolocator.dart';
part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final MockRepository repo;
  ProfileBloc(this.repo) : super(ProfileInitial()) {
    on<LoadStatesEvent>((e, emit) async {
      emit(ProfileLoading());
      try {
        final data = await repo.loadStatesDistricts();
        emit(StatesLoaded(data));
      } catch (ex) {
        emit(ProfileFailure('Failed to load states'));
      }
    });

    on<GetLocationEvent>((e, emit) async {
      emit(ProfileLoading());
      try {
        final pos = await repo.getCurrentLocation();
        emit(LocationLoaded(latitude: pos.latitude, longitude: pos.longitude));
      } catch (ex) {
        emit(ProfileFailure('Location permission denied or error'));
      }
    });

    on<SaveProfileEvent>((e, emit) async {
      emit(ProfileSaving());
      final ok = await repo.saveProfile(e.user);
      if (ok) emit(ProfileSaved(e.user));
      else emit(ProfileFailure('Failed to save'));
    });
  }
}
