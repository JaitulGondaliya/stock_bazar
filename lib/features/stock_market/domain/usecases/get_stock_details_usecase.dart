import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../entities/stock_entity.dart';
import '../repositories/stock_repository.dart';

@lazySingleton
class GetStockDetailsUseCase {
  final StockRepository repository;

  GetStockDetailsUseCase(this.repository);

  Future<Either<Failure, StockEntity>> call(String symbol) async {
    return await repository.getStockDetails(symbol);
  }
}
