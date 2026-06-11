import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../logic/posts/post_cubit.dart';
import '../../logic/posts/post_state.dart';
import '../../logic/profile/profile_cubit.dart';
import '../widgets/post_card.dart';
import '../widgets/user_avatar.dart';
import 'post_details_screen.dart';

class OtherProfileScreen extends StatelessWidget {
  const OtherProfileScreen({super.key, required this.userId});

  final String userId;

  @override
  Widget build(BuildContext context) {
    final postCubit = context.read<PostCubit>();
    final fakeUser = postCubit.getFakeUser(userId);
    final myProfile = context.read<ProfileCubit>().state.profile;
    final isMe = myProfile?.uid == userId;
    final name = isMe ? myProfile?.name ?? 'Пользователь' : fakeUser?.name ?? 'Пользователь';
    final email = isMe ? myProfile?.email ?? '' : fakeUser?.email ?? '';
    final bio = isMe ? myProfile?.bio ?? '' : fakeUser?.bio ?? 'Профиль пользователя';
    final avatarPath = isMe ? myProfile?.avatarPath : fakeUser?.avatarPath;

    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: BlocBuilder<PostCubit, PostState>(
        builder: (context, state) {
          final posts = state.posts.where((post) => post.authorId == userId).toList();

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Center(
                child: UserAvatar(name: name, avatarPath: avatarPath, radius: 56),
              ),
              const SizedBox(height: 16),
              Text(
                name,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              Text(email, textAlign: TextAlign.center),
              const SizedBox(height: 8),
              Text(bio, textAlign: TextAlign.center),
              const Divider(height: 32),
              Text(
                'Посты пользователя',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              if (posts.isEmpty) const Text('Постов пока нет.'),
              ...posts.map(
                (post) => PostCard(
                  post: post,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => PostDetailsScreen(post: post),
                    ),
                  ),
                  onAuthorTap: () {},
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
