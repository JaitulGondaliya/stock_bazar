import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/holding_entity.dart';
import '../../domain/repositories/portfolio_repository.dart';
import '../datasources/portfolio_local_data_source.dart';

@LazySingleton(as: PortfolioRepository)
class PortfolioRepositoryImpl implements PortfolioRepository {
  final PortfolioLocalDataSource localDataSource;

  PortfolioRepositoryImpl(this.localDataSource);

  @override
  Future<Either<Failure, List<HoldingEntity>>> getHoldings() async {
    try {
      final localHoldings = await localDataSource.getHoldings();
      return Right(localHoldings);
    } on CacheException {
      return const Left(CacheFailure());
    }
  }
}
