import 'package:donate_near_frontend/blocs/auth/bloc/auth_bloc.dart';
import 'package:donate_near_frontend/blocs/requests/bloc/requests_bloc.dart';
import 'package:donate_near_frontend/screens/donations_screen.dart';
import 'package:donate_near_frontend/screens/profile_screen.dart';
import 'package:donate_near_frontend/screens/requests_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/request_model.dart';
import '../../theme.dart';
import '../widgets/custom_navbar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  List<Widget> _pages = [];

  @override
  void initState() {
    super.initState();
    context.read<RequestsBloc>().add(FetchRequestsEvent());
    _pages = [
      const HomeMainPage(),
      const DonationsScreen(),
      const RequestsScreen(),
      // For Profile, we read auth state; if not authenticated go to Login; but our mock has no user
      Builder(builder: (context) {
        final auth = context.read<AuthBloc>().state;
        String phone = '';
        if (auth is Authenticated) phone = auth.user.phone;
        return ProfileScreen(phone: phone);
      }),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: CustomNavBar(selectedIndex: _selectedIndex, onTabChange: (i) => setState(() => _selectedIndex = i)),
    );
  }
}

class HomeMainPage extends StatelessWidget {
  const HomeMainPage({super.key});

  Widget _buildBloodCard(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      decoration: BoxDecoration(color: AppColors.lightPink, borderRadius: BorderRadius.circular(16)),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 84, height: 84,
            decoration: BoxDecoration(color: AppColors.richRed, borderRadius: BorderRadius.circular(12)),
            child: Center(child: Text('B+', style: TextStyle(color: AppColors.white, fontSize: 26, fontWeight: FontWeight.bold))),
          ),
          const SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('My Official Blood Type', style: TextStyle(color: AppColors.mediumGray.withOpacity(0.8))),
            const SizedBox(height: 8),
            Text('B+', style: TextStyle(color: AppColors.deepBlue, fontSize: 22, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text('6 times donated this year', style: TextStyle(color: AppColors.mediumGray)),
          ])),
          Column(
            children: [
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.richRed),
                onPressed: () {},
                icon: const Icon(Icons.bloodtype),
                label: const Text('Donate'),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.request_page),
                label: const Text('Request'),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildRequestTile(BuildContext ctx, RequestModel r) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: AppColors.softBlue, child: Text(r.bloodGroup, style: const TextStyle(fontWeight: FontWeight.bold))),
        title: Text(r.name, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text('${r.message}\n${r.district}, ${r.state} • ${r.distanceKm?.toStringAsFixed(1) ?? '-'} km', maxLines: 2),
        trailing: Column(children: [
          if (r.distanceKm != null && r.distanceKm! < 5) Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: AppColors.richRed, borderRadius: BorderRadius.circular(8)), child: const Text('Urgent', style: TextStyle(color: Colors.white))),
          const SizedBox(height: 6),
          IconButton(icon: const Icon(Icons.call), onPressed: () {}),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<RequestsBloc, RequestsState>(
        builder: (context, state) {
          List<RequestModel> list = [];
          if (state is RequestsLoaded) list = state.requests;
          // TODO: sort by same district first — for now we show as is; real logic will use profile district and geolocation
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                _buildBloodCard(context),
                const SizedBox(height: 16),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('What do you want?', style: Theme.of(context).textTheme.titleLarge),
                  TextButton(onPressed: () {}, child: const Text('See All'))
                ]),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(child: ElevatedButton.icon(onPressed: () {}, icon: const Icon(Icons.favorite), label: const Text('Donate Blood'))),
                    const SizedBox(width: 12),
                    Expanded(child: OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.request_page), label: const Text('Request Blood'))),
                  ],
                ),
                const SizedBox(height: 18),
                Expanded(
                  child: state is RequestsLoading ? const Center(child: CircularProgressIndicator()) : ListView.builder(
                    itemCount: list.length,
                    itemBuilder: (context, i) => _buildRequestTile(context, list[i]),
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
