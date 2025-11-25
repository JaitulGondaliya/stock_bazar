import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class PositionsView extends StatelessWidget {
  const PositionsView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    // Dummy Data
    final positions = [
      {
        'symbol': 'RELIANCE',
        'qty': 10,
        'avg': 2450.0,
        'ltp': 2500.0,
        'pnl': 500.0,
        'pnlPercent': 2.04,
        'product': 'CNC',
      },
      {
        'symbol': 'TATASTEEL',
        'qty': 50,
        'avg': 110.0,
        'ltp': 108.0,
        'pnl': -100.0,
        'pnlPercent': -1.81,
        'product': 'MIS',
      },
      {
        'symbol': 'INFY',
        'qty': 5,
        'avg': 1400.0,
        'ltp': 1420.0,
        'pnl': 100.0,
        'pnlPercent': 1.42,
        'product': 'CNC',
      },
    ];

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: positions.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final pos = positions[index];
        final isProfit = (pos['pnl'] as double) >= 0;
        final profitColor = colors.success;
        final lossColor = colors.error;

        return Container(
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          pos['symbol'] as String,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: colors.primaryText,
                              ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.blue.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            pos['product'] as String,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: Colors.blue,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '${isProfit ? '+' : ''}₹${(pos['pnl'] as double).toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: isProfit ? profitColor : lossColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${pos['qty']} Qty. @ ₹${(pos['avg'] as double).toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colors.secondaryText,
                      ),
                    ),
                    Text(
                      'LTP: ₹${(pos['ltp'] as double).toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colors.secondaryText,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
