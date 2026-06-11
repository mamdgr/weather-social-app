import 'package:equatable/equatable.dart';

class UserProfileModel extends Equatable {
  const UserProfileModel({
    required this.uid,
    required this.name,
    required this.email,
    this.avatarPath,
    this.bio = 'Люблю наблюдать за погодой и делиться прогнозами.',
  });

  final String uid;
  final String name;
  final String email;
  final String? avatarPath;
  final String bio;

  UserProfileModel copyWith({
    String? name,
    String? email,
    String? avatarPath,
    String? bio,
  }) {
    return UserProfileModel(
      uid: uid,
      name: name ?? this.name,
      email: email ?? this.email,
      avatarPath: avatarPath ?? this.avatarPath,
      bio: bio ?? this.bio,
    );
  }

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      uid: json['uid'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      avatarPath: json['avatarPath'] as String?,
      bio: json['bio'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'uid': uid,
        'name': name,
        'email': email,
        'avatarPath': avatarPath,
        'bio': bio,
      };

  @override
  List<Object?> get props => [uid, name, email, avatarPath, bio];
}
