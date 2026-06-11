import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../logic/posts/post_cubit.dart';
import '../../logic/profile/profile_state.dart';
import '../../logic/profile/profile_cubit.dart';
import '../../models/weather_model.dart';
import '../widgets/weather_card.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key, required this.weather});

  final WeatherModel weather;

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final _commentController = TextEditingController();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Новый пост')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          WeatherCard(weather: widget.weather),
          const SizedBox(height: 16),
          TextField(
            controller: _commentController,
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: 'Комментарий к погоде',
              hintText: 'Например: сегодня лучше взять зонт...',
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: _publish,
            icon: const Icon(Icons.send),
            label: const Text('Опубликовать'),
          ),
        ],
      ),
    );
  }

  Future<void> _publish() async {
    final profile = context.read<ProfileCubit>().state.profile;

    if (profile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Профиль ещё не загружен')),
      );
      return;
    }

    final comment = _commentController.text.trim();
    if (comment.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Введите комментарий')),
      );
      return;
    }

    await context.read<PostCubit>().addPost(
          profile: profile,
          weather: widget.weather,
          comment: comment,
        );

    if (!mounted) return;
    Navigator.of(context).pop();
  }
}
