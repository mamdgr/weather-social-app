import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/post_repository.dart';
import '../../models/user_profile_model.dart';
import '../../models/weather_model.dart';
import 'post_state.dart';

class PostCubit extends Cubit<PostState> {
  PostCubit(this._repository) : super(const PostState.initial());

  final PostRepository _repository;

  Future<void> loadPosts() async {
    emit(state.copyWith(status: PostStatus.loading));

    try {
      final posts = await _repository.getPosts();
      emit(state.copyWith(status: PostStatus.success, posts: posts));
    } catch (error) {
      emit(
        state.copyWith(
          status: PostStatus.failure,
          errorMessage: 'Не удалось загрузить посты: $error',
        ),
      );
    }
  }

  Future<void> addPost({
    required UserProfileModel profile,
    required WeatherModel weather,
    required String comment,
  }) async {
    await _repository.addPost(profile: profile, weather: weather, comment: comment);
    await loadPosts();
  }

  UserProfileModel? getFakeUser(String uid) => _repository.getFakeUser(uid);
}
