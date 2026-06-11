import 'package:equatable/equatable.dart';

class AuthUser extends Equatable {
  const AuthUser({
    required this.uid,
    required this.email,
    required this.isAnonymous,
  });

  final String uid;
  final String email;
  final bool isAnonymous;

  @override
  List<Object?> get props => [uid, email, isAnonymous];
}
