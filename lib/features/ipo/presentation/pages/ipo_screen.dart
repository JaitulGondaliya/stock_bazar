import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import '../bloc/ipo_bloc.dart';
import '../widgets/ipo_card.dart';

class IpoScreen extends StatelessWidget {
  const IpoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetIt.I<IpoBloc>()..add(LoadIposEvent()),
      child: const IpoView(),
    );
  }
}

class IpoView extends StatelessWidget {
  const IpoView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('IPOs'),
          actions: [
            IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Ongoing'),
              Tab(text: 'Upcoming'),
              Tab(text: 'Applied'),
            ],
          ),
        ),
        body: BlocBuilder<IpoBloc, IpoState>(
          builder: (context, state) {
            if (state is IpoLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is IpoLoaded) {
              final ongoing = state.ipos.where((i) => i.status == 'Open').toList();
              final upcoming = state.ipos.where((i) => i.status == 'Upcoming').toList();
              final applied = state.ipos.where((i) => i.status == 'Closed').toList(); // Mocking Closed as Applied for demo

              return TabBarView(
                children: [
                  _buildList(ongoing),
                  _buildList(upcoming),
                  _buildList(applied),
                ],
              );
            } else if (state is IpoError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }

  Widget _buildList(List ipos) {
    if (ipos.isEmpty) {
      return const Center(child: Text('No IPOs found'));
    }
    return ListView.builder(
      itemCount: ipos.length,
      itemBuilder: (context, index) {
        return IpoCard(ipo: ipos[index]);
      },
    );
  }
}
