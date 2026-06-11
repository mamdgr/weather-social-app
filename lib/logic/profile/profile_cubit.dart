import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/profile_repository.dart';
import '../../models/auth_user.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._repository) : super(const ProfileState.initial());

  final ProfileRepository _repository;

  Future<void> loadProfile(AuthUser user) async {
    emit(state.copyWith(status: ProfileStatus.loading));

    try {
      final profile = await _repository.getProfile(user);
      emit(state.copyWith(status: ProfileStatus.success, profile: profile));
    } catch (error) {
      emit(
        state.copyWith(
          status: ProfileStatus.failure,
          errorMessage: 'Не удалось загрузить профиль: $error',
        ),
      );
    }
  }

  Future<void> updateName(String name) async {
    final profile = state.profile;
    if (profile == null) return;

    final updated = profile.copyWith(name: name.trim());
    await _repository.saveProfile(updated);
    emit(state.copyWith(status: ProfileStatus.success, profile: updated));
  }

  Future<void> updateBio(String bio) async {
    final profile = state.profile;
    if (profile == null) return;

    final updated = profile.copyWith(bio: bio.trim());
    await _repository.saveProfile(updated);
    emit(state.copyWith(status: ProfileStatus.success, profile: updated));
  }

  Future<void> updateAvatar(String path) async {
    final profile = state.profile;
    if (profile == null) return;

    final updated = profile.copyWith(avatarPath: path);
    await _repository.saveProfile(updated);
    emit(state.copyWith(status: ProfileStatus.success, profile: updated));
  }
}
