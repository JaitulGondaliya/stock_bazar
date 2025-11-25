import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/bloc/theme_bloc.dart';
import '../bloc/account_bloc.dart';
import '../widgets/settings_group.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetIt.I<AccountBloc>()..add(LoadProfileEvent()),
      child: const AccountView(),
    );
  }
}

class AccountView extends StatelessWidget {
  const AccountView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      appBar: AppBar(title: const Text('Account')),
      body: BlocConsumer<AccountBloc, AccountState>(
        listener: (context, state) {
          if (state is AccountLoggedOut) {
            context.go('/login');
          }
        },
        builder: (context, state) {
          if (state is AccountLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is AccountLoaded) {
            final profile = state.profile;
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Center(
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundColor: colors.surface,
                        backgroundImage: profile.profilePictureUrl != null
                            ? NetworkImage(profile.profilePictureUrl!)
                            : null,
                        child: profile.profilePictureUrl == null
                            ? Icon(
                                Icons.person,
                                size: 40,
                                color: colors.primaryText,
                              )
                            : null,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        profile.name,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colors.primaryText,
                        ),
                      ),
                      Text(
                        profile.email,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colors.secondaryText,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                _buildSectionHeader(context, 'Account Settings'),
                const SizedBox(height: 8),
                SettingsGroup(
                  children: [
                    _buildListTile(
                      context,
                      Icons.person_outline,
                      'Profile',
                      onTap: () async {
                        final result = await context.push(
                          '/account/profile',
                          extra: profile,
                        );
                        if (result == true && context.mounted) {
                          context.read<AccountBloc>().add(LoadProfileEvent());
                        }
                      },
                    ),
                    _buildListTile(
                      context,
                      Icons.account_balance_wallet_outlined,
                      'Bank Details',
                      onTap: () {
                        context.push('/account/bank');
                      },
                    ),
                    _buildListTile(
                      context,
                      Icons.history,
                      'Order History',
                      onTap: () {
                        // Navigate to Order History (using Dashboard Orders tab for now or new screen)
                        // For now, just show a snackbar or navigate to dashboard orders if possible
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Order History coming soon'),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                _buildSectionHeader(context, 'App Settings'),
                const SizedBox(height: 8),
                SettingsGroup(
                  children: [
                    _buildListTile(
                      context,
                      Icons.notifications_outlined,
                      'Notifications',
                      onTap: () {},
                    ),
                    _buildListTile(
                      context,
                      Icons.security,
                      'Security',
                      onTap: () {
                        context.push('/account/security');
                      },
                    ),
                    _buildListTile(
                      context,
                      Icons.language,
                      'Language',
                      onTap: () {
                        context.push('/account/language');
                      },
                    ),
                    _buildThemeToggle(context),
                  ],
                ),
                const SizedBox(height: 24),
                SettingsGroup(
                  children: [
                    _buildListTile(
                      context,
                      Icons.help_outline,
                      'Help & Support',
                      onTap: () {},
                    ),
                    _buildListTile(
                      context,
                      Icons.logout,
                      'Logout',
                      textColor: colors.error,
                      iconColor: colors.error,
                      onTap: () {
                        context.read<AccountBloc>().add(LogoutEvent());
                      },
                    ),
                  ],
                ),
              ],
            );
          } else if (state is AccountError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox();
        },
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
          color: context.colors.primaryText,
        ),
      ),
    );
  }

  Widget _buildListTile(
    BuildContext context,
    IconData icon,
    String title, {
    VoidCallback? onTap,
    Color? textColor,
    Color? iconColor,
  }) {
    final colors = context.colors;
    return ListTile(
      leading: Icon(icon, color: iconColor ?? colors.primaryText),
      title: Text(
        title,
        style: Theme.of(
          context,
        ).textTheme.bodyLarge?.copyWith(color: textColor ?? colors.primaryText),
      ),
      trailing: Icon(Icons.chevron_right, color: colors.secondaryText),
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  Widget _buildThemeToggle(BuildContext context) {
    final colors = context.colors;
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        final isDark = state.themeMode == ThemeMode.dark;
        return ListTile(
          leading: Icon(
            isDark ? Icons.dark_mode : Icons.light_mode,
            color: colors.primaryText,
          ),
          title: Text(
            'Dark Mode',
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: colors.primaryText),
          ),
          trailing: Switch(
            value: isDark,
            onChanged: (value) {
              context.read<ThemeBloc>().add(ToggleThemeEvent());
            },
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        );
      },
    );
  }
}
