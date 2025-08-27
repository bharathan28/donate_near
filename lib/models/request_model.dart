import 'package:equatable/equatable.dart';

class RequestModel extends Equatable {
  final String id;
  final String name;
  final String phone;
  final String bloodGroup;
  final String district;
  final String state;
  final String message;
  final double? distanceKm;
  final DateTime timestamp;

  const RequestModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.bloodGroup,
    required this.district,
    required this.state,
    required this.message,
    this.distanceKm,
    required this.timestamp,
  });

  @override
  List<Object?> get props => [id, name, phone, bloodGroup, district, state, message, distanceKm, timestamp];
}
