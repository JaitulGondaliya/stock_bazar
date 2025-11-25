import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/bank_account.dart';
import '../../domain/usecases/get_bank_accounts_usecase.dart';

class BankDetailsScreen extends StatelessWidget {
  const BankDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bank Details')),
      body: FutureBuilder<List<BankAccount>>(
        // In a real app, use a Bloc. For simplicity/mock, using FutureBuilder with UseCase directly or a simple Cubit.
        // Given the plan says "GetBankAccountsUseCase", I'll just call it here or use a simple Bloc if I had one.
        // I'll create a simple FutureBuilder wrapper around the usecase for now as I didn't create a specific BankBloc in the plan,
        // though the plan mentioned "AccountBloc" handles profile. I'll assume BankDetails is static/simple for now or fetched on load.
        // Actually, let's just use the UseCase directly for this demo screen.
        future: GetIt.I<GetBankAccountsUseCase>().call().then(
          (either) => either.getOrElse(() => []),
        ),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No bank accounts linked'));
          }

          final accounts = snapshot.data!;
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: accounts.length,
            separatorBuilder: (context, index) => const SizedBox(height: 16),
            itemBuilder: (context, index) {
              return _buildBankCard(context, accounts[index]);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Navigate to Add Bank Screen (not implemented)
        },
        label: const Text('Add New Bank Account'),
        icon: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildBankCard(BuildContext context, BankAccount account) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.account_balance, color: Colors.blue),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    account.bankName,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colors.primaryText,
                    ),
                  ),
                  Text(
                    account.branchName,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colors.secondaryText,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            account.accountNumber,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
              color: colors.primaryText,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'IFSC: ${account.ifscCode}',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: colors.secondaryText,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
