import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/widgets/feature_placeholder.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: 'Settings',
            onPressed: () => Navigator.of(context).pushNamed('/settings'),
          ),
        ],
      ),
      body: const FeaturePlaceholder(
        icon: Icons.home_outlined,
        title: 'Welcome to BANKPREP',
        description: 'Your offline study space. Username setup arrives next.',
      ),
    );
  }
}
