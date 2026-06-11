import '../../models/auth_user.dart';
import '../../models/user_profile_model.dart';
import '../services/local_storage_service.dart';

class ProfileRepository {
  ProfileRepository(this._localStorage);

  final LocalStorageService _localStorage;

  String _profileKey(String uid) => 'profile_$uid';

  Future<UserProfileModel> getProfile(AuthUser user) async {
    final json = _localStorage.readJson(_profileKey(user.uid));

    if (json != null) {
      return UserProfileModel.fromJson(json);
    }

    final name = user.isAnonymous ? 'Демо пользователь' : user.email.split('@').first;

    final profile = UserProfileModel(
      uid: user.uid,
      name: name,
      email: user.email,
    );

    await saveProfile(profile);
    return profile;
  }

  Future<void> saveProfile(UserProfileModel profile) async {
    await _localStorage.saveJson(_profileKey(profile.uid), profile.toJson());
  }
}
