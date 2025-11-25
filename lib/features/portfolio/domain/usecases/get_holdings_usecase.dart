import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../entities/holding_entity.dart';
import '../repositories/portfolio_repository.dart';

@lazySingleton
class GetHoldingsUseCase {
  final PortfolioRepository repository;

  GetHoldingsUseCase(this.repository);

  Future<Either<Failure, List<HoldingEntity>>> call() async {
    return await repository.getHoldings();
  }
}
