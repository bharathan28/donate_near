import 'package:donate_near_frontend/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../blocs/profile/profile_bloc.dart';
import '../../../models/user_model.dart';
import 'package:intl/intl.dart';

class ProfileScreen extends StatefulWidget {
  final String phone;
  const ProfileScreen({super.key, required this.phone});

  @override State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  DateTime? _dob;
  String? _bloodGroup;
  String? _stateSelected;
  String? _districtSelected;
  List<String> bloodGroups = ['A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-'];
  List<String> districts = [];
  Map<String, dynamic>? statesData;

  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(LoadStatesEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Complete Profile')),
      body: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state is StatesLoaded) {
            setState(() {
              statesData = state.data;
            });
          } else if (state is LocationLoaded) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Location captured')));
          } else if (state is ProfileSaved) {
            // After save go to home
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
          } else if (state is ProfileFailure) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: ListView(
              children: [
                TextField(controller: _name, decoration: const InputDecoration(labelText: 'Full Name')),
                const SizedBox(height: 12),
                TextField(controller: _email, decoration: const InputDecoration(labelText: 'Email')),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: _bloodGroup,
                  hint: const Text('Blood Group'),
                  items: bloodGroups.map((bg) => DropdownMenuItem(value: bg, child: Text(bg))).toList(),
                  onChanged: (v) => setState(() => _bloodGroup = v),
                ),
                const SizedBox(height: 12),
                ListTile(
                  title: Text(_dob == null ? 'Date of Birth' : DateFormat('yyyy-MM-dd').format(_dob!)),
                  trailing: const Icon(Icons.calendar_month),
                  onTap: () async {
                    final d = await showDatePicker(context: context, initialDate: DateTime(1998), firstDate: DateTime(1940), lastDate: DateTime.now());
                    if (d != null) setState(() => _dob = d);
                  },
                ),
                const SizedBox(height: 12),
                // States & districts from JSON
                if (statesData == null) const Center(child: CircularProgressIndicator()) else Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DropdownButtonFormField<String>(
                      value: _stateSelected,
                      hint: const Text('Select State'),
                      items: (statesData!['states'] as List).map((s) => DropdownMenuItem(value: s['name'] as String, child: Text(s['name'] as String))).toList(),
                      onChanged: (v) {
                        setState(() {
                          _stateSelected = v;
                          final selected = (statesData!['states'] as List).firstWhere((x) => x['name'] == v);
                          districts = List<String>.from(selected['districts']);
                          _districtSelected = null;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: _districtSelected,
                      hint: const Text('Select District'),
                      items: districts.map((d) => DropdownMenuItem(value: d, child: Text(d))).toList(),
                      onChanged: (v) => setState(() => _districtSelected = v),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            icon: const Icon(Icons.my_location),
                            label: const Text('Use Current Location'),
                            onPressed: () {
                              context.read<ProfileBloc>().add(GetLocationEvent());
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton.icon(
                            icon: const Icon(Icons.save),
                            label: const Text('Save Profile'),
                            onPressed: () {
                              final user = UserModel(
                                id: 'user_${widget.phone}',
                                name: _name.text.trim(),
                                phone: widget.phone,
                                email: _email.text.trim(),
                                bloodGroup: _bloodGroup ?? '',
                                state: _stateSelected ?? '',
                                district: _districtSelected ?? '',
                                dob: _dob,
                                latitude: null,
                                longitude: null,
                              );
                              context.read<ProfileBloc>().add(SaveProfileEvent(user));
                            },
                          ),
                        ),
                      ],
                    )
                  ],
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
