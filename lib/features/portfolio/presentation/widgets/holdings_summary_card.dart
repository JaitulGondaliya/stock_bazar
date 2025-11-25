import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class HoldingsSummaryCard extends StatelessWidget {
  final double totalInvestment;
  final double currentValue;
  final double overallPnL;
  final double overallPnLPercentage;
  final double todaysPnL;
  final double todaysPnLPercentage;

  const HoldingsSummaryCard({
    super.key,
    required this.totalInvestment,
    required this.currentValue,
    required this.overallPnL,
    required this.overallPnLPercentage,
    required this.todaysPnL,
    required this.todaysPnLPercentage,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final profitColor = colors.success;
    final lossColor = colors.error;

    final overallIsProfit = overallPnL >= 0;
    final todayIsProfit = todaysPnL >= 0;

    return Card(
      margin: const EdgeInsets.all(16),
      color: const Color(0xFF1E293B), // Keep dark card background for summary
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildInfoColumn(
                  theme,
                  'Total Investment',
                  '₹${totalInvestment.toStringAsFixed(2)}',
                  Colors.white,
                ),
                _buildInfoColumn(
                  theme,
                  'Current Value',
                  '₹${currentValue.toStringAsFixed(2)}',
                  Colors.white,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildInfoColumn(
                  theme,
                  'Overall P&L',
                  '${overallIsProfit ? '+' : ''}₹${overallPnL.toStringAsFixed(2)}',
                  overallIsProfit ? profitColor : lossColor,
                  subtitle:
                      '${overallIsProfit ? '+' : ''}${overallPnLPercentage.toStringAsFixed(2)}%',
                ),
                _buildInfoColumn(
                  theme,
                  'Today\'s P&L',
                  '${todayIsProfit ? '+' : ''}₹${todaysPnL.toStringAsFixed(2)}',
                  todayIsProfit ? profitColor : lossColor,
                  subtitle:
                      '${todayIsProfit ? '+' : ''}${todaysPnLPercentage.toStringAsFixed(2)}%',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoColumn(
    ThemeData theme,
    String label,
    String value,
    Color valueColor, {
    String? subtitle,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: theme.textTheme.titleMedium?.copyWith(
            color: valueColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        if (subtitle != null)
          Text(
            subtitle,
            style: theme.textTheme.bodySmall?.copyWith(color: valueColor),
          ),
      ],
    );
  }
}
