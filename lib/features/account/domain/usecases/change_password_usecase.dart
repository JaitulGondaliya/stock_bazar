import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../repositories/account_repository.dart';

@lazySingleton
class ChangePasswordUseCase {
  final AccountRepository repository;

  ChangePasswordUseCase(this.repository);

  Future<Either<Failure, void>> call(
    String oldPassword,
    String newPassword,
  ) async {
    return repository.changePassword(oldPassword, newPassword);
  }
}
