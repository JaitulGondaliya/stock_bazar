import 'package:equatable/equatable.dart';

class StockEntity extends Equatable {
  final String symbol;
  final String companyName;
  final double price;
  final double change;
  final double changePercentage;

  const StockEntity({
    required this.symbol,
    required this.companyName,
    required this.price,
    required this.change,
    required this.changePercentage,
  });

  @override
  List<Object?> get props => [symbol, companyName, price, change, changePercentage];
}
