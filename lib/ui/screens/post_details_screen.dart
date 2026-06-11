import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../models/weather_post_model.dart';
import '../widgets/user_avatar.dart';

class PostDetailsScreen extends StatelessWidget {
  const PostDetailsScreen({super.key, required this.post});

  final WeatherPostModel post;

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('dd.MM.yyyy HH:mm');

    return Scaffold(
      appBar: AppBar(title: const Text('Пост')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      UserAvatar(
                        name: post.authorName,
                        avatarPath: post.authorAvatarPath,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              post.authorName,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Text(dateFormat.format(post.createdAt)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 32),
                  Text(
                    post.cityName,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${post.temperature.toStringAsFixed(1)} °C',
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                  Text(post.weatherDescription),
                  const SizedBox(height: 16),
                  Text(post.comment),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () => _showReportDialog(context),
            icon: const Icon(Icons.flag),
            label: const Text('Пожаловаться'),
          ),
        ],
      ),
    );
  }

  void _showReportDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Жалоба отправлена'),
        content: const Text('Это учебное модальное окно. Реальная отправка жалобы не выполняется.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('ОК'),
          ),
        ],
      ),
    );
  }
}
