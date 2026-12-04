import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tactis'),
        backgroundColor: Theme.of(context).colorScheme.surfaceBright,
      ),
      body: const Center(
        child: const Text('Home, sweet home!')
      ),
    );
  }
}