import 'package:donate_near_frontend/screens/login_screen.dart';
import 'package:flutter/material.dart';
import '../../../theme.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _index = 0;

  final List<Map<String, String>> slides = [
    {"title": "Donate Blood, Save Lives", "subtitle": "Be a hero — donate blood regularly."},
    {"title": "Find Donors Nearby", "subtitle": "Connect to donors in your district quickly."},
    {"title": "Fast Emergency Requests", "subtitle": "Request or donate blood in emergency situations."},
  ];

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: slides.length,
                onPageChanged: (i) => setState(() => _index = i),
                itemBuilder: (context, i) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // place your onboarding images in assets/images/ob1.png etc.
                        SizedBox(
                          height: w * 0.55,
                          child: Image.asset('assets/images/image${i+1}.png', fit: BoxFit.contain),
                        ),
                        const SizedBox(height: 30),
                        Text(slides[i]['title']!, style: Theme.of(context).textTheme.titleLarge, textAlign: TextAlign.center),
                        const SizedBox(height: 12),
                        Text(slides[i]['subtitle']!, style: Theme.of(context).textTheme.bodyLarge, textAlign: TextAlign.center),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(slides.length, (i) {
              return AnimatedContainer(duration: const Duration(milliseconds: 250), margin: const EdgeInsets.all(6), width: _index == i ? 24 : 10, height: 8, decoration: BoxDecoration(color: _index == i ? AppColors.deepBlue : AppColors.softBlue, borderRadius: BorderRadius.circular(8)));
            })),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.richRed, minimumSize: const Size.fromHeight(52)),
                  onPressed: () {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
                  },
                  child: const Text("Let’s Get Started", style: TextStyle(fontSize: 16)),
                ),
              ),
            ),
            const SizedBox(height: 14),
          ],
        ),
      ),
    );
  }
}
