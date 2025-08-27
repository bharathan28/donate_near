part of 'requests_bloc.dart';

abstract class RequestsState {}
class RequestsInitial extends RequestsState {}
class RequestsLoading extends RequestsState {}
class RequestsLoaded extends RequestsState {
  final List<RequestModel> requests;
  RequestsLoaded(this.requests);
}
class RequestsFailure extends RequestsState {
  final String message;
  RequestsFailure(this.message);
}
