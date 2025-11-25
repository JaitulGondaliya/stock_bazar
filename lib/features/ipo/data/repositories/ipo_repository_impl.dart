import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/ipo_entity.dart';
import '../../domain/repositories/ipo_repository.dart';
import '../datasources/ipo_local_data_source.dart';

@LazySingleton(as: IpoRepository)
class IpoRepositoryImpl implements IpoRepository {
  final IpoLocalDataSource localDataSource;

  IpoRepositoryImpl(this.localDataSource);

  @override
  Future<Either<Failure, List<IpoEntity>>> getIpos() async {
    try {
      final localIpos = await localDataSource.getIpos();
      return Right(localIpos);
    } on CacheException {
      return const Left(CacheFailure());
    }
  }
}
