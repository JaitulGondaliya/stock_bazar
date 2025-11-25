import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/stock_entity.dart';
import '../../domain/usecases/get_stock_details_usecase.dart';

part 'stock_detail_event.dart';
part 'stock_detail_state.dart';

@injectable
class StockDetailBloc extends Bloc<StockDetailEvent, StockDetailState> {
  final GetStockDetailsUseCase getStockDetails;

  StockDetailBloc(this.getStockDetails) : super(StockDetailInitial()) {
    on<LoadStockDetailsEvent>(_onLoadStockDetails);
  }

  Future<void> _onLoadStockDetails(
    LoadStockDetailsEvent event,
    Emitter<StockDetailState> emit,
  ) async {
    emit(StockDetailLoading());
    final result = await getStockDetails(event.symbol);
    result.fold(
      (failure) => emit(StockDetailError(failure.message)),
      (stock) => emit(StockDetailLoaded(stock)),
    );
  }
}
