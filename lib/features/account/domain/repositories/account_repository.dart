import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/user_profile.dart';
import '../entities/bank_account.dart';

abstract class AccountRepository {
  Future<Either<Failure, UserProfile>> getProfile();
  Future<Either<Failure, void>> updateProfile(UserProfile profile);
  Future<Either<Failure, List<BankAccount>>> getBankAccounts();
  Future<Either<Failure, void>> changePassword(
    String oldPassword,
    String newPassword,
  );
}
