import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class AzkarScreen extends StatefulWidget {
  const AzkarScreen({super.key});
  @override
  State<AzkarScreen> createState() => _AzkarScreenState();
}

class _AzkarScreenState extends State<AzkarScreen> {
  static const _tabs = ['Morning', 'Evening', 'After Salah'];

  // (arabic, transliteration, target count)
  static const _data = <List<(String, String, int)>>[
    [
      ('أَسْتَغْفِرُ اللَّهَ', 'Astaghfirullah', 100),
      ('سُبْحَانَ اللَّهِ', 'SubhanAllah', 100),
      ('الْحَمْدُ لِلَّهِ', 'Alhamdulillah', 100),
      ('اللَّهُ أَكْبَرُ', 'Allahu Akbar', 100),
    ],
    [
      ('لَا إِلَٰهَ إِلَّا اللَّهُ', 'La ilaha illallah', 100),
      ('أَسْتَغْفِرُ اللَّهَ', 'Astaghfirullah', 100),
    ],
    [
      ('سُبْحَانَ اللَّهِ', 'SubhanAllah', 33),
      ('الْحَمْدُ لِلَّهِ', 'Alhamdulillah', 33),
      ('اللَّهُ أَكْبَرُ', 'Allahu Akbar', 34),
    ],
  ];

  int _tab = 0;
  final Map<String, int> _counts = {};

  @override
  Widget build(BuildContext context) {
    final items = _data[_tab];
    return NasihaPage(
      title: 'Azkar',
      body: Column(children: [
        SegmentedPills(
            labels: _tabs,
            index: _tab,
            onChanged: (i) => setState(() => _tab = i)),
        const SizedBox(height: 14),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            itemCount: items.length,
            itemBuilder: (_, i) {
              final it = items[i];
              final key = '$_tab-$i';
              final done = _counts[key] ?? 0;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: SoftCard(
                  onTap: () {
                    if (done < it.$3) setState(() => _counts[key] = done + 1);
                  },
                  child: Row(children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: const BoxDecoration(
                          color: C.sand, shape: BoxShape.circle),
                      child: const Icon(Icons.spa_outlined, color: C.gold),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(it.$1,
                              textDirection: TextDirection.rtl,
                              style: arabic(22)),
                          Text(it.$2,
                              style: const TextStyle(
                                  color: C.muted, fontSize: 13)),
                        ],
                      ),
                    ),
                    Column(children: [
                      SizedBox(
                        width: 34,
                        height: 34,
                        child: CircularProgressIndicator(
                          value: done / it.$3,
                          strokeWidth: 3,
                          color: C.gold,
                          backgroundColor: C.sand,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text('$done/${it.$3}',
                          style: const TextStyle(
                              fontSize: 10, color: C.muted)),
                    ]),
                  ]),
                ),
              );
            },
          ),
        ),
      ]),
    );
  }
}
