import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/services/auth_service.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/usecases/get_profile_usecase.dart';

part 'account_event.dart';
part 'account_state.dart';

@injectable
class AccountBloc extends Bloc<AccountEvent, AccountState> {
  final GetProfileUseCase getProfile;
  final AuthService authService;

  AccountBloc(this.getProfile, this.authService) : super(AccountInitial()) {
    on<LoadProfileEvent>(_onLoadProfile);
    on<LogoutEvent>(_onLogout);
  }

  Future<void> _onLoadProfile(
    LoadProfileEvent event,
    Emitter<AccountState> emit,
  ) async {
    emit(AccountLoading());
    final result = await getProfile();
    result.fold(
      (failure) => emit(const AccountError('Failed to load profile')),
      (profile) => emit(AccountLoaded(profile: profile)),
    );
  }

  Future<void> _onLogout(LogoutEvent event, Emitter<AccountState> emit) async {
    emit(AccountLoading());
    await authService.logout();
    emit(AccountLoggedOut());
  }
}
