import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../entities/ipo_entity.dart';
import '../repositories/ipo_repository.dart';

@lazySingleton
class GetIposUseCase {
  final IpoRepository repository;

  GetIposUseCase(this.repository);

  Future<Either<Failure, List<IpoEntity>>> call() async {
    return await repository.getIpos();
  }
}
