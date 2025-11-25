import '../../domain/entities/holding_entity.dart';

class HoldingModel extends HoldingEntity {
  const HoldingModel({
    required super.symbol,
    required super.quantity,
    required super.averagePrice,
    required super.ltp,
    required super.pnl,
    required super.pnlPercentage,
  });

  factory HoldingModel.fromJson(Map<String, dynamic> json) {
    return HoldingModel(
      symbol: json['symbol'],
      quantity: json['quantity'],
      averagePrice: (json['averagePrice'] as num).toDouble(),
      ltp: (json['ltp'] as num).toDouble(),
      pnl: (json['pnl'] as num).toDouble(),
      pnlPercentage: (json['pnlPercentage'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'symbol': symbol,
      'quantity': quantity,
      'averagePrice': averagePrice,
      'ltp': ltp,
      'pnl': pnl,
      'pnlPercentage': pnlPercentage,
    };
  }
}
