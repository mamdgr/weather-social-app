import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../logic/auth/auth_cubit.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  var _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Настройки')),
      body: ListView(
        children: [
          SwitchListTile(
            value: _notificationsEnabled,
            title: const Text('Уведомления о погоде'),
            subtitle: const Text('Учебная настройка хранится только в состоянии экрана'),
            onChanged: (value) => setState(() => _notificationsEnabled = value),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('О приложении'),
            subtitle: const Text('Weather Social, учебный проект Flutter'),
            onTap: () => showAboutDialog(
              context: context,
              applicationName: 'Weather Social',
              applicationVersion: '1.0.0',
              applicationIcon: const Icon(Icons.cloud_queue),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Выйти из аккаунта'),
            onTap: () => _confirmLogout(context),
          ),
        ],
      ),
    );
  }

  void _confirmLogout(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Выход из аккаунта'),
        content: const Text('Вы действительно хотите выйти?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Отмена'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              context.read<AuthCubit>().signOut();
            },
            child: const Text('Выйти'),
          ),
        ],
      ),
    );
  }
}
