// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

const _surahs = <(String, String, int)>[
  ('Al-Fatihah', 'The Opening', 7),
  ('Al-Baqarah', 'The Cow', 286),
  ("Ali 'Imran", 'The Family of Imran', 200),
  ("An-Nisa'", 'The Women', 176),
  ("Al-Ma'idah", 'The Table Spread', 120),
  ("Al-An'am", 'The Cattle', 165),
  ("Al-A'raf", 'The Heights', 206),
];

class QuranScreen extends StatefulWidget {
  const QuranScreen({super.key});
  @override
  State<QuranScreen> createState() => _QuranScreenState();
}

class _QuranScreenState extends State<QuranScreen> {
  int _tab = 0; // 0 = Surahs, 1 = Juz

  @override
  Widget build(BuildContext context) {
    return NasihaPage(
      title: 'Quran',
      actions: const [
        Padding(
          padding: EdgeInsets.only(right: 16),
          child: Icon(Icons.settings_outlined),
        ),
      ],
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: 'Search Surah or Ayah',
              hintStyle: const TextStyle(color: C.muted),
              prefixIcon: const Icon(Icons.search, color: C.muted),
              filled: true,
              fillColor: C.card,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 16),
          SoftCard(
            color: C.sand,
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Continue Reading',
                        style: TextStyle(color: C.muted, fontSize: 12),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Surah Al-Kahf',
                        style: serif(22, weight: FontWeight.w600),
                      ),
                      const Text('Ayah 45', style: TextStyle(fontSize: 15)),
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 22,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: C.night,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'Continue',
                          style: TextStyle(color: Colors.white, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.auto_stories,
                  size: 72,
                  color: C.gold.withOpacity(0.7),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          SegmentedPills(
            labels: const ['Surahs', 'Juz'],
            index: _tab,
            onChanged: (i) => setState(() => _tab = i),
          ),
          const SizedBox(height: 12),
          if (_tab == 0)
            for (var i = 0; i < _surahs.length; i++)
              _row(
                '${i + 1}. ${_surahs[i].$1}',
                _surahs[i].$2,
                '${_surahs[i].$3} Ayahs',
              )
          else
            for (var i = 1; i <= 30; i++) _row('Juz $i', 'Part $i of 30', ''),
        ],
      ),
    );
  }

  Widget _row(String title, String sub, String trailing) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: C.sand)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                Text(sub, style: const TextStyle(color: C.muted, fontSize: 12)),
              ],
            ),
          ),
          Text(trailing, style: const TextStyle(color: C.muted, fontSize: 12)),
        ],
      ),
    );
  }
}
