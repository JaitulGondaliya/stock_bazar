import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import '../../../../core/theme/app_colors.dart';
import '../bloc/stock_detail_bloc.dart';
import '../widgets/market_snapshot.dart';
import '../widgets/news_list.dart';
import '../widgets/stock_chart.dart';

class StockDetailScreen extends StatelessWidget {
  final String symbol;

  const StockDetailScreen({super.key, required this.symbol});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          GetIt.I<StockDetailBloc>()..add(LoadStockDetailsEvent(symbol)),
      child: const StockDetailView(),
    );
  }
}

class StockDetailView extends StatelessWidget {
  const StockDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: BlocBuilder<StockDetailBloc, StockDetailState>(
          builder: (context, state) {
            if (state is StockDetailLoaded) {
              return Column(
                children: [
                  Text(state.stock.symbol),
                  Text(
                    'NSE',
                    style: theme.textTheme.bodySmall?.copyWith(fontSize: 10),
                  ),
                ],
              );
            }
            return const Text('Stock Details');
          },
        ),
        actions: [
          IconButton(icon: const Icon(Icons.notifications), onPressed: () {}),
        ],
      ),
      body: BlocBuilder<StockDetailBloc, StockDetailState>(
        builder: (context, state) {
          if (state is StockDetailLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is StockDetailLoaded) {
            final stock = state.stock;
            final isProfit = stock.change >= 0;
            final colors = context.colors;
            final profitColor = colors.success;
            final lossColor = colors.error;
            final color = isProfit ? profitColor : lossColor;

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  '₹${stock.price.toStringAsFixed(2)}',
                  style: theme.textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${isProfit ? '+' : ''}${stock.change.toStringAsFixed(2)} (${stock.changePercentage.toStringAsFixed(2)}%)',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                StockChart(isProfit: isProfit),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: ['1D', '1W', '1M', '1Y', '5Y', 'All']
                      .map(
                        (e) => Text(
                          e,
                          style: TextStyle(
                            color: e == '1D' ? Colors.blue : Colors.grey,
                            fontWeight: e == '1D'
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 32),
                const MarketSnapshot(),
                const SizedBox(height: 32),
                const NewsList(),
                const SizedBox(height: 100), // Space for bottom buttons
              ],
            );
          } else if (state is StockDetailError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox();
        },
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(16),
        color: theme.scaffoldBackgroundColor,
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('SELL'),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.greenAccent,
                  foregroundColor: Colors.black, // Better contrast on green
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('BUY'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
