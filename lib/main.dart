import 'package:donate_near_frontend/blocs/auth/bloc/auth_bloc.dart';
import 'package:donate_near_frontend/blocs/requests/bloc/requests_bloc.dart';
import 'package:donate_near_frontend/screens/onboarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'theme.dart';
import 'repositories/mock_repo.dart';
import 'blocs/profile/profile_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final repo = MockRepository();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(create: (_) => AuthBloc(repo)),
        BlocProvider<ProfileBloc>(create: (_) => ProfileBloc(repo)),
        BlocProvider<RequestsBloc>(create: (_) => RequestsBloc(repo)),
      ],
      child: const BloodConnectApp(),
    ),
  );
}

class BloodConnectApp extends StatelessWidget {
  const BloodConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Blood Connect',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: const OnboardingScreen(),
    );
  }
}