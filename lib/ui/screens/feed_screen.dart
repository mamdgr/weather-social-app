import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../logic/posts/post_cubit.dart';
import '../../logic/posts/post_state.dart';
import '../../logic/weather/weather_state.dart';
import '../../logic/weather/weather_cubit.dart';
import '../widgets/post_card.dart';
import 'create_post_screen.dart';
import 'other_profile_screen.dart';
import 'post_details_screen.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Лента погоды')),
      body: BlocBuilder<PostCubit, PostState>(
        builder: (context, state) {
          if (state.status == PostStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.posts.isEmpty) {
            return const Center(child: Text('Пока нет постов'));
          }

          return RefreshIndicator(
            onRefresh: () => context.read<PostCubit>().loadPosts(),
            child: ListView.builder(
              itemCount: state.posts.length,
              itemBuilder: (context, index) {
                final post = state.posts[index];

                return PostCard(
                  post: post,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => PostDetailsScreen(post: post),
                      ),
                    );
                  },
                  onAuthorTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => OtherProfileScreen(userId: post.authorId),
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final weather = context.read<WeatherCubit>().state.weather;

          if (weather == null) {
            showDialog<void>(
              context: context,
              builder: (_) => const AlertDialog(
                title: Text('Нет данных о погоде'),
                content: Text('Сначала откройте экран погоды и загрузите текущую погоду.'),
              ),
            );
            return;
          }

          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => CreatePostScreen(weather: weather)),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
