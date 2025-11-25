import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/holding_entity.dart';
import '../../domain/usecases/get_holdings_usecase.dart';

part 'portfolio_event.dart';
part 'portfolio_state.dart';

@injectable
class PortfolioBloc extends Bloc<PortfolioEvent, PortfolioState> {
  final GetHoldingsUseCase getHoldings;

  PortfolioBloc(this.getHoldings) : super(PortfolioInitial()) {
    on<LoadHoldingsEvent>(_onLoadHoldings);
  }

  Future<void> _onLoadHoldings(
    LoadHoldingsEvent event,
    Emitter<PortfolioState> emit,
  ) async {
    emit(PortfolioLoading());
    final result = await getHoldings();
    result.fold(
      (failure) => emit(PortfolioError(failure.message)),
      (holdings) => emit(PortfolioLoaded(holdings)),
    );
  }
}
