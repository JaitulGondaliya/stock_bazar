import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../entities/bank_account.dart';
import '../repositories/account_repository.dart';

@lazySingleton
class GetBankAccountsUseCase {
  final AccountRepository repository;

  GetBankAccountsUseCase(this.repository);

  Future<Either<Failure, List<BankAccount>>> call() async {
    return await repository.getBankAccounts();
  }
}
