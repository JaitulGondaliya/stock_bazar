part of 'stock_detail_bloc.dart';

abstract class StockDetailState extends Equatable {
  const StockDetailState();

  @override
  List<Object> get props => [];
}

class StockDetailInitial extends StockDetailState {}

class StockDetailLoading extends StockDetailState {}

class StockDetailLoaded extends StockDetailState {
  final StockEntity stock;

  const StockDetailLoaded(this.stock);

  @override
  List<Object> get props => [stock];
}

class StockDetailError extends StockDetailState {
  final String message;

  const StockDetailError(this.message);

  @override
  List<Object> get props => [message];
}
