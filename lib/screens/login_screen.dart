import 'package:donate_near_frontend/blocs/auth/bloc/auth_bloc.dart';
import 'package:donate_near_frontend/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();
  bool otpMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login / Signup')),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is OtpSent) {
              setState(() => otpMode = true);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('OTP sent (mock). Enter any 6-digit code.')));
            } else if (state is Authenticated) {
              // go to profile if blank, else go home
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
            } else if (state is AuthFailure) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          builder: (context, state) {
            return Column(
              children: [
                const SizedBox(height: 20),
                Text('Welcome to BloodConnect+', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Text('Enter your phone to continue', style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 18),
                TextField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    prefix: const Text('+91 '),
                    hintText: 'Enter phone number',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
                const SizedBox(height: 12),
                if (!otpMode)
                  ElevatedButton(
                    onPressed: () {
                      final phone = _phoneController.text.trim();
                      if (phone.length < 7) {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Enter valid phone')));
                        return;
                      }
                      context.read<AuthBloc>().add(SendOtpEvent(phone));
                    },
                    child: const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Text('Send OTP')),
                  ),
                if (otpMode) ...[
                  const SizedBox(height: 14),
                  TextField(
                    controller: _otpController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: 'Enter OTP (6 digits)',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      final otp = _otpController.text.trim();
                      final phone = _phoneController.text.trim();
                      if (otp.length != 6) {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Enter 6 digit OTP')));
                        return;
                      }
                      context.read<AuthBloc>().add(VerifyOtpEvent(phone, otp));
                    },
                    child: const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Text('Verify OTP')),
                  ),
                ],
                if (state is AuthLoading) const SizedBox(height: 20),
                if (state is AuthLoading) const CircularProgressIndicator(),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    // For quick testing allow skipping to Home
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
                  },
                  child: const Text('Skip for now (Dev Only)'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
