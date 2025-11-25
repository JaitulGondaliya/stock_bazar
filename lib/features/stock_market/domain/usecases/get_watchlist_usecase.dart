import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../entities/stock_entity.dart';
import '../repositories/stock_repository.dart';

@lazySingleton
class GetWatchlistUseCase {
  final StockRepository repository;

  GetWatchlistUseCase(this.repository);

  Future<Either<Failure, List<StockEntity>>> call() async {
    return await repository.getWatchlist();
  }
}
