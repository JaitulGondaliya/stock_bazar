import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/ipo_entity.dart';

abstract class IpoRepository {
  Future<Either<Failure, List<IpoEntity>>> getIpos();
}
