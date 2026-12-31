import 'package:material_ui/material_ui.dart';

class AiAssistantScreen extends StatefulWidget {
  const AiAssistantScreen({super.key});

  @override
  State<AiAssistantScreen> createState() => _AiAssistantScreenState();
}

class _ChatMessage {
  const _ChatMessage({
    required this.text,
    required this.isUser,
  });

  final String text;
  final bool isUser;
}

class _AiAssistantScreenState extends State<AiAssistantScreen> {
  final _inputController = TextEditingController();
  final _scrollController = ScrollController();

  final List<_ChatMessage> _messages = [
    const _ChatMessage(
      isUser: false,
      text:
          'Hi! I\'m the Tensiva Grammar Assistant.\n\n'
          'Ask me about any of the 12 tenses, sentence formation rules, '
          'or paste a sentence to check for common tense mistakes!',
    ),
  ];

  static const _quickPrompts = [
    'Explain Simple Present',
    'Past vs Present Perfect',
    'Check: She go to school',
    'How to form questions?',
  ];

  @override
  void dispose() {
    _inputController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage([String? presetText]) {
    final text = (presetText ?? _inputController.text).trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(_ChatMessage(text: text, isUser: true));
      _messages.add(_ChatMessage(text: _generateReply(text), isUser: false));
      if (presetText == null) _inputController.clear();
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  String _generateReply(String rawInput) {
    final q = rawInput.toLowerCase();

    // Common tense mistake checks
    if (q.contains('she go ') || q.endsWith('she go') || q.contains('he go ')) {
      return 'Mistake detected!\n\n'
          'For third-person singular subjects (he/she/it) in the Simple Present tense, '
          'add -s or -es to the verb.\n\n'
          'Correction: "She goes to school."';
    }
    if (q.contains('buyed')) {
      return 'Mistake detected!\n\n'
          '"Buy" is an irregular verb, so it does not take -ed in the past tense.\n\n'
          'Correction: Use "bought" (e.g., "He bought a new phone yesterday.").';
    }
    if (q.contains('they is') || q.contains('we is')) {
      return 'Mistake detected!\n\n'
          'Plural subjects ("they", "we") use "are" instead of "is" in Present Continuous.\n\n'
          'Correction: "They are playing football now."';
    }
    if (q.contains('have saw') || q.contains('has saw')) {
      return 'Mistake detected!\n\n'
          'After "have" or "has" in Present Perfect, always use the past participle (V3).\n\n'
          'Correction: Use "seen" (e.g., "I have seen that movie.").';
    }
    if (q.contains('will goes') || q.contains('will went')) {
      return 'Mistake detected!\n\n'
          'After "will" in Simple Future, always use the base form of the verb.\n\n'
          'Correction: "We will go tomorrow."';
    }

    // Topic explanations
    if (q.contains('past vs present perfect') ||
        (q.contains('simple past') && q.contains('present perfect'))) {
      return 'Simple Past vs. Present Perfect:\n\n'
          '• Simple Past (V2): Finished action at a specific past time.\n'
          '  "I watched that movie yesterday."\n\n'
          '• Present Perfect (have/has + V3): Past action connected to now, no specific time.\n'
          '  "I have watched that movie already."';
    }
    if (q.contains('simple present')) {
      return 'Simple Present Tense\n'
          'Structure: Subject + Base Verb (+ s/es)\n'
          'Use: Habits, routines, and general facts.\n'
          'Rule: Add -s/-es for he, she, it.\n'
          'Example: "She reads a book every morning."';
    }
    if (q.contains('present continuous')) {
      return 'Present Continuous Tense\n'
          'Structure: Subject + am/is/are + Verb-ing\n'
          'Use: Actions happening right now or temporarily.\n'
          'Example: "They are studying English right now."';
    }
    if (q.contains('present perfect continuous')) {
      return 'Present Perfect Continuous\n'
          'Structure: Subject + have/has been + Verb-ing\n'
          'Use: Actions that started in the past and are still happening.\n'
          'Example: "It has been raining since morning."';
    }
    if (q.contains('present perfect')) {
      return 'Present Perfect Tense\n'
          'Structure: Subject + have/has + Past Participle (V3)\n'
          'Use: Past actions with a result or link to the present.\n'
          'Example: "I have finished my homework."';
    }
    if (q.contains('past continuous')) {
      return 'Past Continuous Tense\n'
          'Structure: Subject + was/were + Verb-ing\n'
          'Use: Ongoing action at a specific moment in the past.\n'
          'Example: "I was walking home when it started to rain."';
    }
    if (q.contains('past perfect continuous')) {
      return 'Past Perfect Continuous\n'
          'Structure: Subject + had been + Verb-ing\n'
          'Use: Ongoing action leading up to another past event.\n'
          'Example: "She had been waiting for two hours."';
    }
    if (q.contains('past perfect')) {
      return 'Past Perfect Tense\n'
          'Structure: Subject + had + Past Participle (V3)\n'
          'Use: Action completed before another past action.\n'
          'Example: "The train had left when we arrived."';
    }
    if (q.contains('simple past')) {
      return 'Simple Past Tense\n'
          'Structure: Subject + Past Verb (V2)\n'
          'Use: Completed actions at a known past time.\n'
          'Example: "We met our friends yesterday."';
    }
    if (q.contains('future continuous')) {
      return 'Future Continuous Tense\n'
          'Structure: Subject + will be + Verb-ing\n'
          'Use: Ongoing action at a specific time in the future.\n'
          'Example: "I will be studying at 8 PM tonight."';
    }
    if (q.contains('future perfect continuous')) {
      return 'Future Perfect Continuous\n'
          'Structure: Subject + will have been + Verb-ing\n'
          'Use: Shows duration of an action up to a future point.\n'
          'Example: "By June, I will have been learning English for a year."';
    }
    if (q.contains('future perfect')) {
      return 'Future Perfect Tense\n'
          'Structure: Subject + will have + Past Participle (V3)\n'
          'Use: Action finished before a specific future deadline.\n'
          'Example: "I will have finished my project by Friday."';
    }
    if (q.contains('simple future') || q.contains('future')) {
      return 'Simple Future Tense\n'
          'Structure: Subject + will + Base Verb\n'
          'Use: Predictions, promises, and decisions for the future.\n'
          'Example: "I will call you tomorrow."';
    }
    if (q.contains('question')) {
      return 'Question Formation:\n'
          'Structure: (Wh-word) + Helping Verb + Subject + Main Verb?\n'
          '• Simple Present: "Does she read every day?"\n'
          '• Simple Past: "Did he finish yesterday?"\n'
          '• Simple Future: "Will you join us tomorrow?"';
    }
    if (q.contains('negative')) {
      return 'Negative Sentence Formation:\n'
          'Structure: Subject + Helping Verb + not + Main Verb\n'
          '• Present: "She does not read every day."\n'
          '• Past: "He did not finish yesterday."\n'
          '• Future: "We will not go tomorrow."';
    }

    return 'I can help you with:\n'
        '• Any of the 12 tenses (ask "Explain Present Perfect")\n'
        '• Comparing tenses (ask "Past vs Present Perfect")\n'
        '• Positive, negative & question rules\n'
        '• Checking mistakes (try "Check: She go to school" or "He buyed a phone")';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.auto_awesome_rounded, size: 22),
            SizedBox(width: 8),
            Text('AI Grammar Assistant'),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final msg = _messages[index];
                  return Align(
                    alignment: msg.isUser
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      constraints: BoxConstraints(
                        maxWidth: MediaQuery.of(context).size.width * 0.82,
                      ),
                      decoration: BoxDecoration(
                        color: msg.isUser
                            ? colors.primary
                            : colors.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        msg.text,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: msg.isUser
                              ? colors.onPrimary
                              : colors.onSurface,
                          height: 1.4,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Row(
                children: [
                  for (final prompt in _quickPrompts)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ActionChip(
                        label: Text(prompt),
                        onPressed: () => _sendMessage(prompt),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 14),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _inputController,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _sendMessage(),
                      decoration: const InputDecoration(
                        hintText: 'Ask a grammar rule or paste a sentence...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(24)),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    onPressed: _sendMessage,
                    icon: const Icon(Icons.send_rounded),
                    tooltip: 'Send',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
