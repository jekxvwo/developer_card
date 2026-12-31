import 'package:material_ui/material_ui.dart';

import 'contact_row.dart';

class ProfileScreen extends StatelessWidget {
  final VoidCallback onThemeChanged;

  const ProfileScreen({super.key, required this.onThemeChanged});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Візитівка розробника'),
        centerTitle: true,
        backgroundColor: theme.colorScheme.primaryContainer,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 32),
              CircleAvatar(
                radius: 55,
                backgroundColor: theme.colorScheme.primaryContainer,
                child: Icon(
                  Icons.person,
                  size: 65,
                  color: theme.colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Віктор Патіюк',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                'Інженерія програмного забезпечення',
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 20),
              const Divider(),
              const SizedBox(height: 12),
              const ContactRow(
                icon: Icons.email,
                text: 'developer@example.com',
              ),
              const ContactRow(icon: Icons.phone, text: '+380 XX XXX XX XX'),
              const ContactRow(icon: Icons.code, text: 'github.com/developer'),
              const ContactRow(icon: Icons.school, text: 'Група АІК44'),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: onThemeChanged,
                icon: const Icon(Icons.brightness_6),
                label: const Text('Змінити тему'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
