import 'package:material_ui/material_ui.dart';

import '../../core/widgets/feature_placeholder.dart';

class FoldersScreen extends StatelessWidget {
  const FoldersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Folders')),
      body: const FeaturePlaceholder(
        icon: Icons.folder_outlined,
        title: 'Subject folders',
        description: 'Organise subjects, subfolders, notes and files locally.',
      ),
    );
  }
}
