import 'package:material_ui/material_ui.dart';
import 'settings.dart';
import 'dart:io';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String tree = '';
  void loadSongs() async {
    String result = '';
    final folder = await loadMusicFolder();
    if (folder == null) return;
    final dir = Directory.fromUri(Uri.parse(folder));
    await for (var entity in dir.list()){
      result = '$result ${entity.path}\n';
    }
    if (!mounted) return;
    setState(() {
      tree = result;
    });
  }

  @override
  void initState() {
    super.initState();
    loadSongs();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tactis'),
        backgroundColor: Theme.of(context).colorScheme.surfaceBright,
      ),
      body: Center(
        child: Text(tree)
      ),
    );
  }
}