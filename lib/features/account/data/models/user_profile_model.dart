import '../../domain/entities/user_profile.dart';

class UserProfileModel extends UserProfile {
  const UserProfileModel({
    required super.id,
    required super.name,
    required super.email,
    required super.mobileNumber,
    required super.dob,
    required super.panNumber,
    super.profilePictureUrl,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      mobileNumber: json['mobileNumber'],
      dob: json['dob'],
      panNumber: json['panNumber'],
      profilePictureUrl: json['profilePictureUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'mobileNumber': mobileNumber,
      'dob': dob,
      'panNumber': panNumber,
      'profilePictureUrl': profilePictureUrl,
    };
  }
}
