import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class _Msg {
  final String text;
  final bool mine;
  final String? arabicText;
  final List<String> sources;
  const _Msg(this.text, this.mine, {this.arabicText, this.sources = const []});
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _controller = TextEditingController();
  final _scroll = ScrollController();

  // Dummy conversation. Later, replace with messages coming from your
  // Cloud Function (which calls Claude + RAG).
  final List<_Msg> _msgs = [
    const _Msg('What does Islam say about patience in difficult times?', true),
    const _Msg(
      'Allah mentions patience in many verses in the Quran.',
      false,
      arabicText: 'وَاصْبِرُوا إِنَّ اللَّهَ مَعَ الصَّابِرِينَ',
      sources: ['Quran 2:153', 'Quran 3:200'],
    ),
  ];

  void _scrollToEnd() => WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scroll.hasClients) {
          _scroll.animateTo(_scroll.position.maxScrollExtent,
              duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
        }
      });

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() => _msgs.add(_Msg(text, true)));
    _controller.clear();
    _scrollToEnd();
    // TODO: call your Firebase Cloud Function here and show the real reply.
    Future.delayed(const Duration(milliseconds: 800), () {
      if (!mounted) return;
      setState(() => _msgs.add(const _Msg(
          'This is a placeholder reply. Soon Claude will answer here with '
          'verses and hadith from the Quran.',
          false)));
      _scrollToEnd();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Widget _bubble(_Msg m) {
    return Align(
      alignment: m.mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.82),
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: m.mine ? C.night : C.card,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(m.text,
                style: TextStyle(
                    color: m.mine ? Colors.white : C.brown, height: 1.45)),
            if (m.arabicText != null) ...[
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: Text(m.arabicText!,
                    textAlign: TextAlign.right,
                    textDirection: TextDirection.rtl,
                    style: arabic(24)),
              ),
            ],
            if (m.sources.isNotEmpty) ...[
              const SizedBox(height: 12),
              const Text('Sources',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
              const SizedBox(height: 8),
              for (final s in m.sources)
                Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  decoration: BoxDecoration(
                    color: C.cream,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: C.sand),
                  ),
                  child: Row(children: [
                    const Icon(Icons.menu_book_outlined, size: 18, color: C.brown),
                    const SizedBox(width: 10),
                    Text(s, style: const TextStyle(fontSize: 13)),
                    const Spacer(),
                    const Icon(Icons.chevron_right, size: 18, color: C.muted),
                  ]),
                ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return NasihaPage(
      titleWidget: Column(children: [
        Text('Nasiha AI', style: serif(20)),
        const Text('Ask anything about Islam',
            style: TextStyle(fontSize: 12, color: C.muted)),
      ]),
      actions: const [
        Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.auto_awesome, color: C.gold)),
      ],
      body: Column(children: [
        Expanded(
          child: ListView(
            controller: _scroll,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            children: [for (final m in _msgs) _bubble(m)],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
          child: Row(children: [
            Expanded(
              child: TextField(
                controller: _controller,
                onSubmitted: (_) => _send(),
                decoration: InputDecoration(
                  hintText: 'Ask a follow up...',
                  hintStyle: const TextStyle(color: C.muted),
                  filled: true,
                  fillColor: C.card,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none),
                ),
              ),
            ),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: _send,
              child: Container(
                width: 52,
                height: 52,
                decoration:
                    const BoxDecoration(color: C.night, shape: BoxShape.circle),
                child: const Icon(Icons.send, color: Colors.white, size: 22),
              ),
            ),
          ]),
        ),
      ]),
    );
  }
}
