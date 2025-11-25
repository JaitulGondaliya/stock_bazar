import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class MarketSnapshot extends StatelessWidget {
  const MarketSnapshot({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Market Snapshot',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: colors.primaryText,
          ),
        ),
        const SizedBox(height: 16),
        _buildRow(context, 'NIFTY 50', '19,425.35', '+0.45%', true),
        const SizedBox(height: 12),
        _buildRow(context, 'BANK NIFTY', '43,890.10', '-0.12%', false),
        const SizedBox(height: 12),
        _buildRow(context, 'SENSEX', '65,340.20', '+0.38%', true),
      ],
    );
  }

  Widget _buildRow(
    BuildContext context,
    String label,
    String value,
    String change,
    bool isPositive,
  ) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final profitColor = colors.success;
    final lossColor = colors.error;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w500,
            color: colors.primaryText,
          ),
        ),
        Row(
          children: [
            Text(
              value,
              style: theme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: colors.primaryText,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              change,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: isPositive ? profitColor : lossColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
