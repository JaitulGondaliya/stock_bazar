import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/bank_account.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/account_repository.dart';
import '../datasources/account_local_data_source.dart';
import '../models/user_profile_model.dart';

@LazySingleton(as: AccountRepository)
class AccountRepositoryImpl implements AccountRepository {
  final AccountLocalDataSource localDataSource;

  AccountRepositoryImpl(this.localDataSource);

  @override
  Future<Either<Failure, UserProfile>> getProfile() async {
    try {
      final profile = await localDataSource.getProfile();
      return Right(profile);
    } catch (e) {
      return const Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> updateProfile(UserProfile profile) async {
    try {
      final profileModel = UserProfileModel(
        id: profile.id,
        name: profile.name,
        email: profile.email,
        mobileNumber: profile.mobileNumber,
        dob: profile.dob,
        panNumber: profile.panNumber,
        profilePictureUrl: profile.profilePictureUrl,
      );
      await localDataSource.updateProfile(profileModel);
      return const Right(null);
    } catch (e) {
      return const Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, List<BankAccount>>> getBankAccounts() async {
    try {
      final accounts = await localDataSource.getBankAccounts();
      return Right(accounts);
    } catch (e) {
      return const Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> changePassword(
    String oldPassword,
    String newPassword,
  ) async {
    try {
      await localDataSource.changePassword(oldPassword, newPassword);
      return const Right(null);
    } catch (e) {
      return const Left(CacheFailure());
    }
  }
}
