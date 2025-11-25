part of 'profile_bloc.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object> get props => [];
}

class UpdateProfileDetailEvent extends ProfileEvent {
  final UserProfile profile;

  const UpdateProfileDetailEvent(this.profile);

  @override
  List<Object> get props => [profile];
}
