import 'package:material_ui/material_ui.dart';
import 'package:file_picker/file_picker.dart';
import 'package:lucide_icons_flutter/lucide_icons_400.dart';
import 'package:music_player/home.dart';
import 'settings.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  var dirSelected = false;

  Future<void> chooseFolder() async {
    var folder = await FilePicker.pickDirectory();
    if (folder != null){
      await saveMusicFolder(folder.toString());
      if (!mounted) return;
      setState(() {
        dirSelected = true;
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tactis'),
        backgroundColor: Theme.of(context).colorScheme.surfaceBright,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsetsGeometry.all(14),
          child: Column(
            mainAxisAlignment: .start,
            children: [
              SizedBox(height: 45,),
              Text('Let\'s get you started!'),
              SizedBox(height: 15,),
              Row(
                mainAxisAlignment: .center,
                children: [
                  Text('Select a folder in which Tactis will look for your music:'),
                  SizedBox(width: 3,),
                  IconButton(
                    iconSize: 26,
                    icon: const Icon(LucideIcons400.folderSearch),
                    tooltip: 'Choose music folder',
                    onPressed: chooseFolder,
                  ),
                ],
              ),
            ],
          )
        )
      ),
      floatingActionButton: TextButton.icon(
        onPressed: dirSelected ? () {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => const HomePage(),)
          );
        } : null,
        style: TextButton.styleFrom(
          backgroundColor: Theme.of(context).colorScheme.surfaceBright,
          padding: const EdgeInsets.all(20),
          disabledBackgroundColor: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.08),
        ),
        icon: const Icon(LucideIcons400.arrowRight),
        label: Text('Next'),
      ),
    );
  }
}
