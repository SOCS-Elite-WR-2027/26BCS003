import 'package:material_ui/material_ui.dart';

import '../../core/widgets/feature_placeholder.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: const FeaturePlaceholder(
        icon: Icons.person_outline,
        title: 'Username settings',
        description: 'Edit your username here in the next milestone.',
      ),
    );
  }
}
