import 'package:material_ui/material_ui.dart';

class PronunciationButton extends StatelessWidget {
  const PronunciationButton({
    super.key,
    required this.text,
  });

  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return IconButton(
      icon: Icon(Icons.volume_up_outlined, size: 20, color: colors.primary),
      tooltip: 'Listen to pronunciation',
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Pronouncing: "$text"'),
            duration: const Duration(seconds: 2),
          ),
        );
      },
    );
  }
}
