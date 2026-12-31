import 'package:material_ui/material_ui.dart';

class WriteSentencesScreen extends StatefulWidget {
  const WriteSentencesScreen({super.key});

  @override
  State<WriteSentencesScreen> createState() => _WriteSentencesScreenState();
}

class _StudentSentence {
  const _StudentSentence({
    required this.tense,
    required this.sentence,
    required this.createdAt,
  });

  final String tense;
  final String sentence;
  final DateTime createdAt;
}

class _WriteSentencesScreenState extends State<WriteSentencesScreen> {
  static const _tenseStructures = <String, String>{
    'Simple Present': 'Subject + Base Verb (+ s/es)',
    'Present Continuous': 'Subject + am/is/are + Verb-ing',
    'Present Perfect': 'Subject + have/has + Past Participle (V3)',
    'Present Perfect Continuous': 'Subject + have/has been + Verb-ing',
    'Simple Past': 'Subject + Past Verb (V2)',
    'Past Continuous': 'Subject + was/were + Verb-ing',
    'Past Perfect': 'Subject + had + Past Participle (V3)',
    'Past Perfect Continuous': 'Subject + had been + Verb-ing',
    'Simple Future': 'Subject + will + Base Verb',
    'Future Continuous': 'Subject + will be + Verb-ing',
    'Future Perfect': 'Subject + will have + Past Participle (V3)',
    'Future Perfect Continuous': 'Subject + will have been + Verb-ing',
  };

  final _formKey = GlobalKey<FormState>();
  final _sentenceController = TextEditingController();
  String _selectedTense = 'Simple Present';
  final List<_StudentSentence> _savedSentences = [];

  @override
  void dispose() {
    _sentenceController.dispose();
    super.dispose();
  }

  void _saveSentence() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final text = _sentenceController.text.trim();
    setState(() {
      _savedSentences.insert(
        0,
        _StudentSentence(
          tense: _selectedTense,
          sentence: text,
          createdAt: DateTime.now(),
        ),
      );
      _sentenceController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Saved under $_selectedTense!'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _deleteSentence(int index) {
    setState(() => _savedSentences.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final currentStructure = _tenseStructures[_selectedTense] ?? '';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Write Your Own Sentences'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Text(
              'Practice Writing Sentences',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Choose any tense, follow the structure guide, and write your own sentence.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 18),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      DropdownButtonFormField<String>(
                        value: _selectedTense,
                        isExpanded: true,
                        decoration: const InputDecoration(
                          labelText: 'Select Tense',
                          prefixIcon: Icon(Icons.menu_book_outlined),
                          border: OutlineInputBorder(),
                        ),
                        items: [
                          for (final tense in _tenseStructures.keys)
                            DropdownMenuItem(value: tense, child: Text(tense)),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _selectedTense = value);
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: colors.primaryContainer,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          'Structure: $currentStructure',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: colors.onPrimaryContainer,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _sentenceController,
                        minLines: 2,
                        maxLines: 4,
                        textCapitalization: TextCapitalization.sentences,
                        decoration: const InputDecoration(
                          labelText: 'Your Sentence',
                          hintText: 'Write a sentence using the selected tense...',
                          border: OutlineInputBorder(),
                          alignLabelWithHint: true,
                        ),
                        validator: (value) {
                          final trimmed = value?.trim() ?? '';
                          if (trimmed.isEmpty) {
                            return 'Please write a sentence before saving.';
                          }
                          if (trimmed.split(RegExp(r'\s+')).length < 3) {
                            return 'Write at least 3 words to form a complete sentence.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 14),
                      FilledButton.icon(
                        onPressed: _saveSentence,
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        icon: const Icon(Icons.save_outlined),
                        label: const Text('Save Sentence'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'My Sentences (${_savedSentences.length})',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (_savedSentences.isNotEmpty)
                  TextButton.icon(
                    onPressed: () => setState(_savedSentences.clear),
                    icon: const Icon(Icons.delete_sweep_outlined, size: 18),
                    label: const Text('Clear All'),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            if (_savedSentences.isEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Icon(
                        Icons.edit_note_rounded,
                        size: 36,
                        color: colors.onSurfaceVariant,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'No sentences yet. Write your first one above!',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              for (var i = 0; i < _savedSentences.length; i++) ...[
                Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: colors.secondaryContainer,
                      child: Icon(
                        Icons.check_rounded,
                        size: 20,
                        color: colors.onSecondaryContainer,
                      ),
                    ),
                    title: Text(
                      _savedSentences[i].sentence,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      '${_savedSentences[i].tense} • '
                      '${_savedSentences[i].createdAt.hour.toString().padLeft(2, '0')}:'
                      '${_savedSentences[i].createdAt.minute.toString().padLeft(2, '0')}',
                    ),
                    trailing: IconButton(
                      icon: Icon(Icons.delete_outline, color: colors.error),
                      tooltip: 'Delete sentence',
                      onPressed: () => _deleteSentence(i),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
          ],
        ),
      ),
    );
  }
}
