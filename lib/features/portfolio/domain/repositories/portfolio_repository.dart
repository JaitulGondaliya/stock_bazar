import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/holding_entity.dart';

abstract class PortfolioRepository {
  Future<Either<Failure, List<HoldingEntity>>> getHoldings();
}
