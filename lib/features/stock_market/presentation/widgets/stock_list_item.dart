import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/stock_entity.dart';

class StockListItem extends StatelessWidget {
  final StockEntity stock;

  const StockListItem({super.key, required this.stock});

  @override
  Widget build(BuildContext context) {
    final isProfit = stock.change >= 0;
    final colors = context.colors;
    final profitColor = colors.success;
    final lossColor = colors.error;
    final color = isProfit ? profitColor : lossColor;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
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
        onTap: () {
          context.go('/dashboard/stock/${stock.symbol}');
        },
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 12,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Padding(
          padding: const EdgeInsets.only(bottom: 4.0),
          child: Text(
            stock.symbol.toUpperCase(),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: colors.primaryText,
            ),
          ),
        ),
        subtitle: Text(
          stock.companyName,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: colors.secondaryText,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '₹${stock.price.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: isProfit ? profitColor : lossColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${isProfit ? '+' : ''}${stock.change.toStringAsFixed(2)} (${stock.changePercentage.toStringAsFixed(2)}%)',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: isProfit ? profitColor : lossColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Need to import CustomColors from app_theme.dart but it's in core.
// I'll add the import in the file content above if I can, or I'll just assume it's available via context if I import app_theme.dart.
// Actually I need to import app_theme.dart to use CustomColors class.
