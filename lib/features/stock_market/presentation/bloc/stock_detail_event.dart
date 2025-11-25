part of 'stock_detail_bloc.dart';

abstract class StockDetailEvent extends Equatable {
  const StockDetailEvent();

  @override
  List<Object> get props => [];
}

class LoadStockDetailsEvent extends StockDetailEvent {
  final String symbol;

  const LoadStockDetailsEvent(this.symbol);

  @override
  List<Object> get props => [symbol];
}
