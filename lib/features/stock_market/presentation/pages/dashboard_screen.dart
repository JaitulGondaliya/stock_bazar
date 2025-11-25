import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import '../bloc/watchlist_bloc.dart';
import '../widgets/market_index_card.dart';
import '../widgets/stock_list_item.dart';
import '../widgets/positions_view.dart';
import '../widgets/orders_view.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetIt.I<WatchlistBloc>()..add(LoadWatchlistEvent()),
      child: const DashboardView(),
    );
  }
}

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('StockBazar'),
          actions: [
            IconButton(
              icon: const CircleAvatar(
                backgroundImage: NetworkImage(
                  'https://i.pravatar.cc/150?img=11',
                ),
              ),
              onPressed: () {},
            ),
            const SizedBox(width: 16),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(110),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search Stocks',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Theme.of(context).cardColor,
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                    ),
                  ),
                ),
                const TabBar(
                  tabs: [
                    Tab(text: 'Watchlist'),
                    Tab(text: 'Positions'),
                    Tab(text: 'Orders'),
                  ],
                ),
              ],
            ),
          ),
        ),
        body: TabBarView(
          children: [
            _buildWatchlistTab(context),
            const PositionsView(),
            const OrdersView(),
          ],
        ),
      ),
    );
  }

  Widget _buildWatchlistTab(BuildContext context) {
    return Column(
      children: [
        const SizedBox(
          height: 8,
        ), // Add some top spacing since search bar is gone
        const MarketIndexCard(),
        const SizedBox(height: 8),
        Expanded(
          child: BlocBuilder<WatchlistBloc, WatchlistState>(
            builder: (context, state) {
              if (state is WatchlistLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is WatchlistLoaded) {
                return ListView.separated(
                  itemCount: state.stocks.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    return StockListItem(stock: state.stocks[index]);
                  },
                );
              } else if (state is WatchlistError) {
                return Center(child: Text(state.message));
              }
              return const SizedBox();
            },
          ),
        ),
      ],
    );
  }
}
