import 'package:material_ui/material_ui.dart';

import '../../core/widgets/feature_placeholder.dart';

class TimerScreen extends StatelessWidget {
  const TimerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Study Timer')),
      body: const FeaturePlaceholder(
        icon: Icons.timer_outlined,
        title: 'Study timer',
        description: 'Track accurate study sessions with start, pause and reset.',
      ),
    );
  }
}
