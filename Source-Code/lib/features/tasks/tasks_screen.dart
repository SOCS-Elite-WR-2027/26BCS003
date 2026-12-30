import 'package:material_ui/material_ui.dart';

import '../../core/widgets/feature_placeholder.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('To-Do')),
      body: const FeaturePlaceholder(
        icon: Icons.checklist_outlined,
        title: 'Study tasks',
        description: 'Add, edit and complete tasks with deadlines, saved offline.',
      ),
    );
  }
}
