import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import '../../../../core/theme/app_colors.dart';
import '../bloc/portfolio_bloc.dart';
import '../widgets/holdings_summary_card.dart';

class HoldingsScreen extends StatelessWidget {
  const HoldingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetIt.I<PortfolioBloc>()..add(LoadHoldingsEvent()),
      child: const HoldingsView(),
    );
  }
}

class HoldingsView extends StatelessWidget {
  const HoldingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Holdings'),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(icon: const Icon(Icons.filter_list), onPressed: () {}),
        ],
      ),
      body: BlocBuilder<PortfolioBloc, PortfolioState>(
        builder: (context, state) {
          if (state is PortfolioLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is PortfolioLoaded) {
            final holdings = state.holdings;
            // Calculate totals
            double totalInvestment = 0;
            double currentValue = 0;
            double overallPnL = 0;
            double todaysPnL = 0;

            for (var holding in holdings) {
              totalInvestment += holding.averagePrice * holding.quantity;
              currentValue += holding.ltp * holding.quantity;
              overallPnL += holding.pnl;
              todaysPnL += holding.pnl * 0.1;
            }

            final double overallPnLPercentage =
                (overallPnL / totalInvestment) * 100;
            final double todaysPnLPercentage =
                (todaysPnL / totalInvestment) * 100;

            return Column(
              children: [
                HoldingsSummaryCard(
                  totalInvestment: totalInvestment,
                  currentValue: currentValue,
                  overallPnL: overallPnL,
                  overallPnLPercentage: overallPnLPercentage,
                  todaysPnL: todaysPnL,
                  todaysPnLPercentage: todaysPnLPercentage,
                ),
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.only(bottom: 16),
                    itemCount: holdings.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final holding = holdings[index];
                      final isProfit = holding.pnl >= 0;
                      final colors = context.colors;
                      final profitColor = colors.success;
                      final lossColor = colors.error;

                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: colors.surface,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 16,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          title: Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  holding.symbol.toUpperCase(),
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                        color: colors.primaryText,
                                      ),
                                ),
                                Text(
                                  '${isProfit ? '+' : ''}₹${holding.pnl.toStringAsFixed(2)} (${holding.pnlPercentage.toStringAsFixed(2)}%)',
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: isProfit
                                            ? profitColor
                                            : lossColor,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          subtitle: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${holding.quantity} Qty. @ ${holding.averagePrice.toStringAsFixed(2)}',
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      color: colors.secondaryText,
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                              Text(
                                'LTP: ₹${holding.ltp.toStringAsFixed(2)}',
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      color: colors.secondaryText,
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          } else if (state is PortfolioError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox();
        },
      ),
    );
  }
}
