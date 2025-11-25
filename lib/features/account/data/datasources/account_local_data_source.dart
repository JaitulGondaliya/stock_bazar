import 'package:injectable/injectable.dart';
import '../models/user_profile_model.dart';
import '../models/bank_account_model.dart';

abstract class AccountLocalDataSource {
  Future<UserProfileModel> getProfile();
  Future<void> updateProfile(UserProfileModel profile);
  Future<List<BankAccountModel>> getBankAccounts();
  Future<void> changePassword(String oldPassword, String newPassword);
}

@LazySingleton(as: AccountLocalDataSource)
class AccountLocalDataSourceImpl implements AccountLocalDataSource {
  UserProfileModel _profile = const UserProfileModel(
    id: '1',
    name: 'John Doe',
    email: 'john.doe@example.com',
    mobileNumber: '+91 9876543210',
    dob: '01/01/1990',
    panNumber: 'ABCDE1234F',
    profilePictureUrl: 'https://i.pravatar.cc/300',
  );

  final List<BankAccountModel> _bankAccounts = [
    const BankAccountModel(
      id: '1',
      bankName: 'HDFC Bank',
      accountNumber: 'XXXX XXXX 1234',
      ifscCode: 'HDFC0001234',
      branchName: 'Mumbai Main Branch',
    ),
    const BankAccountModel(
      id: '2',
      bankName: 'SBI',
      accountNumber: 'XXXX XXXX 5678',
      ifscCode: 'SBIN0005678',
      branchName: 'Delhi Central Branch',
    ),
  ];

  @override
  Future<UserProfileModel> getProfile() async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate delay
    return _profile;
  }

  @override
  Future<void> updateProfile(UserProfileModel profile) async {
    await Future.delayed(const Duration(seconds: 1));
    _profile = profile;
  }

  @override
  Future<List<BankAccountModel>> getBankAccounts() async {
    await Future.delayed(const Duration(seconds: 1));
    return _bankAccounts;
  }

  @override
  Future<void> changePassword(String oldPassword, String newPassword) async {
    await Future.delayed(const Duration(seconds: 1));
    // In a real app, we would verify oldPassword here
  }
}
