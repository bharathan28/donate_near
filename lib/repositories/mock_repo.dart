import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import '../models/request_model.dart';
import '../models/user_model.dart';

class MockRepository {
  // load states/districts json from assets
  Future<Map<String, dynamic>> loadStatesDistricts() async {
    final s = await rootBundle.loadString('\assets\districts.json');
    return json.decode(s) as Map<String, dynamic>;
  }

  // Mock OTP send
  Future<bool> sendOtp(String phone) async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }

  // Mock OTP verify
  Future<UserModel> verifyOtp(String phone, String otp) async {
    await Future.delayed(const Duration(seconds: 1));
    // return a user with minimal info (you'll update profile next)
    return UserModel(
      id: 'u_${phone}',
      name: '',
      phone: phone,
      email: '',
      bloodGroup: '',
      state: '',
      district: '',
      dob: null,
      latitude: null,
      longitude: null,
    );
  }

  // Save profile locally (mock)
  Future<bool> saveProfile(UserModel user) async {
    await Future.delayed(const Duration(milliseconds: 800));
    return true;
  }

  // Get current location
  Future<Position> getCurrentLocation() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    return await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
  }

  // Mock list of requests
  Future<List<RequestModel>> fetchRequests() async {
    await Future.delayed(const Duration(milliseconds: 700));
    // sample data: note district and lat/lng (null allowed)
    return [
      RequestModel(id: 'r1', name: 'Ajay', phone: '999990001', bloodGroup: 'B+', district: 'Chennai', state: 'Tamil Nadu', message: 'Needs B+ urgently', distanceKm: 1.2, timestamp: DateTime.now().subtract(const Duration(hours: 1))),
      RequestModel(id: 'r2', name: 'Priya', phone: '999990002', bloodGroup: 'O+', district: 'Coimbatore', state: 'Tamil Nadu', message: 'Operation scheduled', distanceKm: 78.0, timestamp: DateTime.now().subtract(const Duration(days: 1))),
      RequestModel(id: 'r3', name: 'Ravi', phone: '999990003', bloodGroup: 'AB+', district: 'Chennai', state: 'Tamil Nadu', message: 'Emergency', distanceKm: 2.3, timestamp: DateTime.now().subtract(const Duration(hours: 3))),
      RequestModel(id: 'r4', name: 'Neha', phone: '999990004', bloodGroup: 'A+', district: 'Bengaluru', state: 'Karnataka', message: 'Transfusion required', distanceKm: 290.0, timestamp: DateTime.now().subtract(const Duration(days: 3))),
    ];
  }
}
