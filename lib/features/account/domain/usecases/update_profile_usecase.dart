import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../entities/user_profile.dart';
import '../repositories/account_repository.dart';

@lazySingleton
class UpdateProfileUseCase {
  final AccountRepository repository;

  UpdateProfileUseCase(this.repository);

  Future<Either<Failure, void>> call(UserProfile profile) async {
    return await repository.updateProfile(profile);
  }
}
