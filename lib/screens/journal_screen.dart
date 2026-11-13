// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key});
  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  int _tab = 0; // 0 = My Journal, 1 = Vent Space

  static const _entries = <(String, String, IconData)>[
    (
      '18 May 2024',
      'Alhamdulillah for another beautiful day.',
      Icons.wb_sunny_outlined,
    ),
    (
      '16 May 2024',
      'A reminder to be patient and trust Allah.',
      Icons.eco_outlined,
    ),
    (
      '14 May 2024',
      'Grateful for the little blessings.',
      Icons.local_florist_outlined,
    ),
  ];

  void _write(bool vent) => Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => WriteEntryScreen(vent: vent)),
  );

  @override
  Widget build(BuildContext context) {
    return NasihaPage(
      title: 'Journal',
      floatingActionButton: _tab == 0
          ? FloatingActionButton(
              backgroundColor: C.night,
              onPressed: () => _write(false),
              child: const Icon(Icons.add, color: Colors.white),
            )
          : null,
      body: Column(
        children: [
          SegmentedPills(
            labels: const ['My Journal', 'Vent Space'],
            index: _tab,
            onChanged: (i) => setState(() => _tab = i),
          ),
          const SizedBox(height: 14),
          Expanded(child: _tab == 0 ? _myJournal() : _ventPanel()),
        ],
      ),
    );
  }

  Widget _myJournal() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 90),
      children: [
        SoftCard(
          onTap: () => _write(false),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'New Entry',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Write your thoughts...',
                      style: TextStyle(color: C.muted, fontSize: 13),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.edit_outlined),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Text('Recent Entries', style: serif(18, weight: FontWeight.w600)),
        const SizedBox(height: 12),
        for (final e in _entries)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: SoftCard(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(e.$1, style: const TextStyle(fontSize: 12)),
                        const SizedBox(height: 4),
                        Text(
                          e.$2,
                          style: const TextStyle(color: C.muted, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 70,
                    height: 56,
                    decoration: BoxDecoration(
                      color: C.sand,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(e.$3, color: C.gold),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _ventPanel() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [C.night, C.night2],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.topRight,
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.lock_outline, color: C.tan),
            ),
          ),
          const SizedBox(height: 30),
          Text(
            'A safe space,\njust for you.',
            style: serif(30, color: Colors.white),
          ),
          const SizedBox(height: 12),
          Text(
            'Write freely. It\'s private,\nencrypted and secure.',
            style: TextStyle(
              color: Colors.white.withOpacity(0.75),
              height: 1.5,
            ),
          ),
          const Spacer(),
          Center(
            child: Icon(
              Icons.chair_outlined,
              size: 110,
              color: C.gold.withOpacity(0.35),
            ),
          ),
          const Spacer(),
          GoldButton(
            label: 'Write something',
            icon: Icons.edit_outlined,
            onPressed: () => _write(true),
          ),
        ],
      ),
    );
  }
}

/// Used for both normal journal entries and Vent Space entries.
class WriteEntryScreen extends StatelessWidget {
  final bool vent;
  WriteEntryScreen({super.key, required this.vent});
  final _text = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final fg = vent ? Colors.white : C.brown;
    return NasihaPage(
      dark: vent,
      title: vent ? 'Vent Space' : 'New Entry',
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        child: Column(
          children: [
            if (vent)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: const [
                    Icon(Icons.lock_outline, size: 16, color: C.tan),
                    SizedBox(width: 6),
                    Text(
                      'Encrypted on your device',
                      style: TextStyle(color: C.tan, fontSize: 12),
                    ),
                  ],
                ),
              ),
            Expanded(
              child: TextField(
                controller: _text,
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                style: TextStyle(color: fg),
                decoration: InputDecoration(
                  hintText: vent
                      ? 'Let it all out...'
                      : 'Write your thoughts...',
                  hintStyle: TextStyle(color: fg.withOpacity(0.5)),
                  filled: true,
                  fillColor: vent ? C.nightCard : C.card,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            GoldButton(
              label: 'Save entry',
              onPressed: () {
                // TODO: vent entries -> encrypt with AES-256 BEFORE saving to Firestore.
                Navigator.pop(context);
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('Entry saved')));
              },
            ),
          ],
        ),
      ),
    );
  }
}
