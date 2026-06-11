import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../models/weather_post_model.dart';
import 'user_avatar.dart';

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.post,
    required this.onTap,
    required this.onAuthorTap,
  });

  final WeatherPostModel post;
  final VoidCallback onTap;
  final VoidCallback onAuthorTap;

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('dd.MM.yyyy HH:mm');

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: UserAvatar(
                  name: post.authorName,
                  avatarPath: post.authorAvatarPath,
                  radius: 24,
                ),
                title: Text(post.authorName),
                subtitle: Text(dateFormat.format(post.createdAt)),
                onTap: onAuthorTap,
              ),
              const SizedBox(height: 8),
              Text(
                '${post.cityName}: ${post.temperature.toStringAsFixed(1)} °C, ${post.weatherDescription}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text(post.comment),
            ],
          ),
        ),
      ),
    );
  }
}
