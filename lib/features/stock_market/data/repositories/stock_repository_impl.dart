import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/stock_entity.dart';
import '../../domain/repositories/stock_repository.dart';
import '../datasources/stock_local_data_source.dart';

@LazySingleton(as: StockRepository)
class StockRepositoryImpl implements StockRepository {
  final StockLocalDataSource localDataSource;

  StockRepositoryImpl(this.localDataSource);

  @override
  Future<Either<Failure, List<StockEntity>>> getWatchlist() async {
    try {
      final localStocks = await localDataSource.getWatchlist();
      return Right(localStocks);
    } on CacheException {
      return const Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, List<StockEntity>>> searchStocks(String query) async {
    try {
      final localStocks = await localDataSource.searchStocks(query);
      return Right(localStocks);
    } on CacheException {
      return const Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, StockEntity>> getStockDetails(String symbol) async {
    try {
      final stock = await localDataSource.getStockDetails(symbol);
      return Right(stock);
    } on Exception {
      return const Left(CacheFailure());
    }
  }
}
