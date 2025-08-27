import 'package:donate_near_frontend/models/request_model.dart';
import 'package:donate_near_frontend/repositories/mock_repo.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'requests_event.dart';
part 'requests_state.dart';

class RequestsBloc extends Bloc<RequestsEvent, RequestsState> {
  final MockRepository repo;
  RequestsBloc(this.repo) : super(RequestsInitial()) {
    on<FetchRequestsEvent>((e, emit) async {
      emit(RequestsLoading());
      try {
        final list = await repo.fetchRequests();
        emit(RequestsLoaded(list));
      } catch (ex) {
        emit(RequestsFailure('Failed to load requests'));
      }
    });
  }
}
