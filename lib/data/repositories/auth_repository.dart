import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/auth_user.dart';

class AuthRepository {
  AuthRepository({
    required SharedPreferences preferences,
    required bool firebaseReady,
  })  : _preferences = preferences,
        _firebaseReady = firebaseReady;

  static const _demoAuthKey = 'demo_auth_enabled';

  final SharedPreferences _preferences;
  final bool _firebaseReady;

  Future<AuthUser?> getCurrentUser() async {
    if (_firebaseReady) {
      final user = firebase_auth.FirebaseAuth.instance.currentUser;
      if (user != null) return _mapFirebaseUser(user);
    }

    final demoEnabled = _preferences.getBool(_demoAuthKey) ?? false;
    if (demoEnabled) {
      return const AuthUser(
        uid: 'demo-user',
        email: 'demo@weather.app',
        isAnonymous: true,
      );
    }

    return null;
  }

  Future<AuthUser> signIn({required String email, required String password}) async {
    if (_firebaseReady) {
      final credential = await firebase_auth.FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
      return _mapFirebaseUser(credential.user!);
    }

    await _preferences.setBool(_demoAuthKey, true);
    return AuthUser(uid: email, email: email, isAnonymous: false);
  }

  Future<AuthUser> signUp({required String email, required String password}) async {
    if (_firebaseReady) {
      final credential = await firebase_auth.FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      return _mapFirebaseUser(credential.user!);
    }

    await _preferences.setBool(_demoAuthKey, true);
    return AuthUser(uid: email, email: email, isAnonymous: false);
  }

  Future<AuthUser> signInDemo() async {
    if (_firebaseReady) {
      final credential = await firebase_auth.FirebaseAuth.instance.signInAnonymously();
      return _mapFirebaseUser(credential.user!);
    }

    await _preferences.setBool(_demoAuthKey, true);
    return const AuthUser(
      uid: 'demo-user',
      email: 'demo@weather.app',
      isAnonymous: true,
    );
  }

  Future<void> signOut() async {
    if (_firebaseReady) {
      await firebase_auth.FirebaseAuth.instance.signOut();
    }
    await _preferences.setBool(_demoAuthKey, false);
  }

  AuthUser _mapFirebaseUser(firebase_auth.User user) {
    return AuthUser(
      uid: user.uid,
      email: user.email ?? 'anonymous@weather.app',
      isAnonymous: user.isAnonymous,
    );
  }
}
