import 'package:equatable/equatable.dart';

import '../../models/weather_post_model.dart';

enum PostStatus { initial, loading, success, failure }

class PostState extends Equatable {
  const PostState({
    required this.status,
    this.posts = const [],
    this.errorMessage,
  });

  const PostState.initial() : this(status: PostStatus.initial);

  final PostStatus status;
  final List<WeatherPostModel> posts;
  final String? errorMessage;

  PostState copyWith({
    PostStatus? status,
    List<WeatherPostModel>? posts,
    String? errorMessage,
  }) {
    return PostState(
      status: status ?? this.status,
      posts: posts ?? this.posts,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, posts, errorMessage];
}
