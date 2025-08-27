import 'package:donate_near_frontend/blocs/requests/bloc/requests_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RequestsScreen extends StatelessWidget {
  const RequestsScreen({super.key});
  @override Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<RequestsBloc, RequestsState>(
        builder: (context, state) {
          if (state is RequestsLoading) return const Center(child: CircularProgressIndicator());
          if (state is RequestsLoaded) {
            final list = state.requests;
            return ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: list.length,
              itemBuilder: (ctx, i) {
                final r = list[i];
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(child: Text(r.bloodGroup)),
                    title: Text(r.name),
                    subtitle: Text('${r.district}, ${r.state}'),
                    trailing: IconButton(icon: const Icon(Icons.call), onPressed: () {}),
                  ),
                );
              },
            );
          }
          return const Center(child: Text('No requests'));
        },
      ),
    );
  }
}
