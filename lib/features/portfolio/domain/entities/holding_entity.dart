import 'package:equatable/equatable.dart';

class HoldingEntity extends Equatable {
  final String symbol;
  final int quantity;
  final double averagePrice;
  final double ltp; // Last Traded Price
  final double pnl; // Profit and Loss
  final double pnlPercentage;

  const HoldingEntity({
    required this.symbol,
    required this.quantity,
    required this.averagePrice,
    required this.ltp,
    required this.pnl,
    required this.pnlPercentage,
  });

  @override
  List<Object?> get props => [symbol, quantity, averagePrice, ltp, pnl, pnlPercentage];
}
