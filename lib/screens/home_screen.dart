import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import 'prayer_times_screen.dart';
import 'tasbeeh_screen.dart';
import 'azkar_screen.dart';

class HomeScreen extends StatelessWidget {
  /// Switches the bottom tab (1 = Quran, 2 = AI Chat, 3 = Journal).
  final ValueChanged<int> onTab;
  const HomeScreen({super.key, required this.onTab});

  void _open(BuildContext context, Widget screen) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => screen));

  void _soon(BuildContext context, String name) =>
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('$name is coming soon')));

  @override
  Widget build(BuildContext context) {
    final tiles = <(IconData, String, VoidCallback)>[
      (Icons.access_time, 'Prayer Times', () => _open(context, const PrayerTimesScreen())),
      (Icons.explore_outlined, 'Qibla', () => _soon(context, 'Qibla compass')),
      (Icons.menu_book_outlined, 'Quran', () => onTab(1)),
      (Icons.blur_circular, 'Tasbeeh', () => _open(context, const TasbeehScreen())),
      (Icons.spa_outlined, 'Azkar', () => _open(context, const AzkarScreen())),
      (Icons.edit_note, 'Journal', () => onTab(3)),
      (Icons.chat_bubble_outline, 'AI Chat', () => onTab(2)),
      (Icons.nightlight_outlined, 'Sleep Mode', () => _soon(context, 'Sleep Mode')),
    ];

    return NasihaPage(
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Row(children: const [
            Icon(Icons.menu),
            Spacer(),
            Icon(Icons.notifications_none),
          ]),
          const SizedBox(height: 18),
          const Text('Assalamu Alaikum,',
              style: TextStyle(color: C.muted, fontSize: 16)),
          Row(children: [
            Text('Ayesha', style: serif(34, weight: FontWeight.w600)),
            const SizedBox(width: 8),
            const Icon(Icons.favorite, color: C.tan, size: 20),
          ]),
          const SizedBox(height: 2),
          const Text('May Allah bless your day',
              style: TextStyle(color: C.muted, fontSize: 13)),
          const SizedBox(height: 18),

          // Daily verse
          SoftCard(
            color: C.sand,
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: const [
                  Text('Daily Verse',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  Spacer(),
                  Icon(Icons.bookmark_border, size: 20, color: C.muted),
                ]),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: Text('وَاصْبِرُوا إِنَّ اللَّهَ مَعَ الصَّابِرِينَ',
                      textAlign: TextAlign.right,
                      textDirection: TextDirection.rtl,
                      style: arabic(24)),
                ),
                const SizedBox(height: 8),
                const Text('"And be patient, indeed,\nAllah is with the patient."',
                    style: TextStyle(color: C.muted, height: 1.4)),
                const SizedBox(height: 4),
                const Text('(Quran 2:153)',
                    style: TextStyle(color: C.muted, fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(height: 22),

          Text("Today's Essentials",
              style: serif(18, weight: FontWeight.w600)),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.82,
            children: [
              for (final t in tiles)
                SoftCard(
                  padding: const EdgeInsets.all(6),
                  radius: 16,
                  onTap: t.$3,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(t.$1, color: C.gold, size: 28),
                      const SizedBox(height: 6),
                      Text(t.$2,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          style: const TextStyle(fontSize: 11)),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 22),

          Text('Continue Your Journey',
              style: serif(18, weight: FontWeight.w600)),
          const SizedBox(height: 12),
          SoftCard(
            onTap: () => onTab(1),
            child: Row(children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                    color: C.sand, borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.menu_book, color: C.gold),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Surah Al-Kahf',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    Text('Last read: Ayah 45',
                        style: TextStyle(color: C.muted, fontSize: 12)),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                decoration: BoxDecoration(
                    color: C.night, borderRadius: BorderRadius.circular(20)),
                child: const Text('Continue',
                    style: TextStyle(color: Colors.white, fontSize: 12)),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}
