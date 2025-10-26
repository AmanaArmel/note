import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:note/features/settings/ux/managers/settings_provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Appearance',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        SwitchListTile(
          title: const Text('Dark Mode'),
          value: settings.themeMode == ThemeMode.dark,
          onChanged: (_) => settings.toggleTheme(),
        ),
        const SizedBox(height: 12),
        Text(
          'Primary Color',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (final color in SettingsProvider.availablePrimaryColors)
              _ColorChoice(
                color: color,
                selected: color.value == settings.primarySeedColor.value,
                onTap: () => settings.setPrimaryColor(color),
              ),
          ],
        ),
      ],
    );
  }
}

class _ColorChoice extends StatelessWidget {
  const _ColorChoice({required this.color, required this.selected, required this.onTap});

  final Color color;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: selected ? Theme.of(context).colorScheme.onPrimary : Colors.white,
            width: selected ? 3 : 1,
          ),
          boxShadow: const [
            BoxShadow(blurRadius: 2, color: Colors.black26, offset: Offset(0, 1)),
          ],
        ),
        child: selected
            ? const Icon(Icons.check, color: Colors.white)
            : null,
      ),
    );
  }
}


