import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/app_provider.dart';
import '../../core/services/ai_tutor_service.dart';

class AiTutorScreen extends StatefulWidget {
  final String? initialPrompt;
  const AiTutorScreen({super.key, this.initialPrompt});

  @override
  State<AiTutorScreen> createState() => _AiTutorScreenState();
}

class _AiTutorScreenState extends State<AiTutorScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<AiTutorMessage> _messages = [];
  String _language = 'ar';
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    _messages.add(
      AiTutorMessage(
        text: 'مرحباً! أنا «الأستاذ الذكي». اسألني عن أي درس، أو اطلب حل معادلة خطوة بخطوة، أو تلخيص درس، أو اختباراً قصيراً!',
        isUser: false,
        timestamp: DateTime.now(),
      ),
    );
    if (widget.initialPrompt != null && widget.initialPrompt!.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _sendMessage(widget.initialPrompt!);
      });
    }
  }

  Future<void> _sendMessage(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty || _sending) return;
    _controller.clear();

    setState(() {
      _messages.add(AiTutorMessage(text: trimmed, isUser: true, timestamp: DateTime.now()));
      _sending = true;
    });

    final provider = context.read<AppProvider>();
    final reply = await AiTutorService.instance.askTutor(
      prompt: trimmed,
      levelId: provider.selectedLevelId,
      language: _language,
      availableLessons: provider.allLessons,
      serverUrl: provider.isOfflineOnly ? null : provider.serverUrl,
    );

    if (!mounted) return;
    setState(() {
      _messages.add(AiTutorMessage(text: reply, isUser: false, timestamp: DateTime.now()));
      _sending = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final quickPrompts = _language == 'ar'
        ? [
            'اشرح المتطابقات الهامة',
            'حل المعادلة 2x + 4 = 10',
            'ملخص مبرهنة فيتاغورس',
            'اختبار قصير في الجذور المربعة',
          ]
        : [
            'Explique les identités remarquables',
            'Résoudre 2x + 4 = 10',
            'Résumé théorème de Pythagore',
          ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('الأستاذ الذكي'),
        actions: [
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'ar', label: Text('العربية')),
              ButtonSegment(value: 'fr', label: Text('FR')),
            ],
            selected: {_language},
            onSelectionChanged: (s) => setState(() => _language = s.first),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: quickPrompts
                  .map((p) => Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: ActionChip(
                          label: Text(p, style: const TextStyle(fontSize: 12)),
                          onPressed: () => _sendMessage(p),
                        ),
                      ))
                  .toList(),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(14),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final m = _messages[index];
                return Align(
                  alignment: m.isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.82),
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: m.isUser ? cs.primary : Theme.of(context).cardTheme.color,
                      borderRadius: BorderRadius.circular(16),
                      border: m.isUser ? null : Border.all(color: cs.outlineVariant),
                    ),
                    child: Text(
                      m.text,
                      style: TextStyle(
                        color: m.isUser ? Colors.white : cs.onSurface,
                        height: 1.55,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          if (_sending) const LinearProgressIndicator(minHeight: 2),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 6, 12, 10),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: InputDecoration(
                        hintText: _language == 'ar' ? 'اكتب سؤالك أو التمرين...' : 'Posez votre question...',
                      ),
                      onSubmitted: _sendMessage,
                    ),
                  ),
                  const SizedBox(width: 8),
                  FloatingActionButton.small(
                    onPressed: () => _sendMessage(_controller.text),
                    child: const Icon(Icons.send_rounded),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
