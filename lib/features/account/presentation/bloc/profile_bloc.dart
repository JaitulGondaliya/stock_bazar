import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/usecases/update_profile_usecase.dart';

part 'profile_event.dart';
part 'profile_state.dart';

@injectable
class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final UpdateProfileUseCase updateProfile;

  ProfileBloc(this.updateProfile) : super(ProfileInitial()) {
    on<UpdateProfileDetailEvent>(_onUpdateProfile);
  }

  Future<void> _onUpdateProfile(
    UpdateProfileDetailEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoading());
    final result = await updateProfile(event.profile);
    result.fold(
      (failure) => emit(const ProfileError('Failed to update profile')),
      (_) => emit(ProfileUpdated()),
    );
  }
}
