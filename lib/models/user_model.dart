import 'package:equatable/equatable.dart';

class UserModel extends Equatable {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String bloodGroup;
  final String state;
  final String district;
  final DateTime? dob;
  final double? latitude;
  final double? longitude;

  const UserModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.bloodGroup,
    required this.state,
    required this.district,
    this.dob,
    this.latitude,
    this.longitude,
  });

  UserModel copyWith({
    String? name, String? email, String? bloodGroup, String? state, String? district, DateTime? dob,
    double? latitude, double? longitude,
  }) {
    return UserModel(
      id: id,
      name: name ?? this.name,
      phone: phone,
      email: email ?? this.email,
      bloodGroup: bloodGroup ?? this.bloodGroup,
      state: state ?? this.state,
      district: district ?? this.district,
      dob: dob ?? this.dob,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }

  @override
  List<Object?> get props => [id, name, phone, email, bloodGroup, state, district, dob, latitude, longitude];
}
