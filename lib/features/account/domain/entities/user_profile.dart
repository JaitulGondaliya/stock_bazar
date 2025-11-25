import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  final String id;
  final String name;
  final String email;
  final String mobileNumber;
  final String dob; // Format: dd/MM/yyyy
  final String panNumber;
  final String? profilePictureUrl;

  const UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.mobileNumber,
    required this.dob,
    required this.panNumber,
    this.profilePictureUrl,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    email,
    mobileNumber,
    dob,
    panNumber,
    profilePictureUrl,
  ];
}
