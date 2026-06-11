import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../logic/posts/post_cubit.dart';
import '../../logic/posts/post_state.dart';
import '../../logic/profile/profile_cubit.dart';
import '../../logic/profile/profile_state.dart';
import '../widgets/post_card.dart';
import '../widgets/user_avatar.dart';
import 'post_details_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Мой профиль')),
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, profileState) {
          final profile = profileState.profile;

          if (profileState.status == ProfileStatus.loading || profile == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return BlocBuilder<PostCubit, PostState>(
            builder: (context, postState) {
              final myPosts = postState.posts
                  .where((post) => post.authorId == profile.uid)
                  .toList();

              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Center(
                    child: Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        UserAvatar(
                          name: profile.name,
                          avatarPath: profile.avatarPath,
                          radius: 52,
                        ),
                        FloatingActionButton.small(
                          onPressed: () => _pickAvatar(context),
                          child: const Icon(Icons.photo_camera),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    profile.name,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  Text(
                    profile.email,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    profile.bio,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _showEditProfileSheet(context, profile.name, profile.bio),
                          icon: const Icon(Icons.edit),
                          label: const Text('Редактировать'),
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 32),
                  Text(
                    'Мои посты',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  if (myPosts.isEmpty)
                    const Text('Вы ещё не публиковали погоду.'),
                  ...myPosts.map(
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
          );
        },
      ),
    );
  }

  Future<void> _pickAvatar(BuildContext context) async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);

    if (image == null) return;
    if (!context.mounted) return;

    await context.read<ProfileCubit>().updateAvatar(image.path);
  }

  void _showEditProfileSheet(BuildContext context, String currentName, String currentBio) {
    final nameController = TextEditingController(text: currentName);
    final bioController = TextEditingController(text: currentBio);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 16,
            bottom: MediaQuery.of(sheetContext).viewInsets.bottom + 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Редактирование профиля',
                style: Theme.of(sheetContext).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Имя'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: bioController,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Описание'),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () async {
                  await context.read<ProfileCubit>().updateName(nameController.text);
                  await context.read<ProfileCubit>().updateBio(bioController.text);
                  if (sheetContext.mounted) Navigator.of(sheetContext).pop();
                },
                child: const Text('Сохранить'),
              ),
            ],
          ),
        );
      },
    );
  }
}
