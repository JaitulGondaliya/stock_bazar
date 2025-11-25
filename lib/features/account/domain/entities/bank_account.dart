import 'package:equatable/equatable.dart';

class BankAccount extends Equatable {
  final String id;
  final String bankName;
  final String accountNumber; // Masked
  final String ifscCode;
  final String branchName;
  final String logoUrl; // Optional, can use a default icon if empty

  const BankAccount({
    required this.id,
    required this.bankName,
    required this.accountNumber,
    required this.ifscCode,
    required this.branchName,
    this.logoUrl = '',
  });

  @override
  List<Object?> get props => [
    id,
    bankName,
    accountNumber,
    ifscCode,
    branchName,
    logoUrl,
  ];
}
