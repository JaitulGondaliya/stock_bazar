import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/stock_entity.dart';
import '../../domain/usecases/get_watchlist_usecase.dart';

part 'watchlist_event.dart';
part 'watchlist_state.dart';

@injectable
class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  final GetWatchlistUseCase getWatchlist;

  WatchlistBloc(this.getWatchlist) : super(WatchlistInitial()) {
    on<LoadWatchlistEvent>(_onLoadWatchlist);
  }

  Future<void> _onLoadWatchlist(
    LoadWatchlistEvent event,
    Emitter<WatchlistState> emit,
  ) async {
    emit(WatchlistLoading());
    final result = await getWatchlist();
    result.fold(
      (failure) => emit(WatchlistError(failure.message)),
      (stocks) => emit(WatchlistLoaded(stocks)),
    );
  }
}
