import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/stock_entity.dart';

abstract class StockRepository {
  Future<Either<Failure, List<StockEntity>>> getWatchlist();
  Future<Either<Failure, List<StockEntity>>> searchStocks(String query);
  Future<Either<Failure, StockEntity>> getStockDetails(String symbol);
}
