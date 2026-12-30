import 'package:material_ui/material_ui.dart';

import '../../core/widgets/feature_placeholder.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Progress')),
      body: const FeaturePlaceholder(
        icon: Icons.bar_chart_outlined,
        title: 'Study progress',
        description: 'Daily and weekly graphs built only from saved sessions.',
      ),
    );
  }
}
