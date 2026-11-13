import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class PrayerTimesScreen extends StatelessWidget {
  const PrayerTimesScreen({super.key});

  // Dummy times. Later: fetch from the Aladhan API using the phone's GPS.
  static const _prayers = <(IconData, String, String)>[
    (Icons.wb_twilight, 'Fajr', '3:45 AM'),
    (Icons.wb_sunny_outlined, 'Dhuhr', '12:15 PM'),
    (Icons.wb_sunny, 'Asr', '5:00 PM'),
    (Icons.wb_twilight, 'Maghrib', '7:15 PM'),
    (Icons.nightlight_round, 'Isha', '8:45 PM'),
  ];

  @override
  Widget build(BuildContext context) {
    return NasihaPage(
      title: 'Prayer Times',
      actions: const [
        Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.settings_outlined, color: C.gold)),
      ],
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.center, children: const [
            Text('Lahore, Pakistan',
                style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(width: 4),
            Icon(Icons.location_on, size: 14, color: C.gold),
          ]),
          const SizedBox(height: 4),
          const Center(
              child: Text('18 May 2024 / 10 Dhul-Qadah 1445',
                  style: TextStyle(color: C.muted, fontSize: 12))),
          const SizedBox(height: 16),
          Container(
            height: 150,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [C.sand, C.tan]),
            ),
            child: Icon(Icons.mosque, size: 100, color: C.night.withOpacity(0.55)),
          ),
          const SizedBox(height: 14),
          SoftCard(
            padding: const EdgeInsets.all(8),
            child: Column(children: [
              for (final p in _prayers)
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 2),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                  decoration: BoxDecoration(
                    color: p.$2 == 'Dhuhr' ? C.sand : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(children: [
                    Icon(p.$1, size: 20, color: C.muted),
                    const SizedBox(width: 14),
                    Text(p.$2,
                        style: const TextStyle(fontWeight: FontWeight.w500)),
                    const Spacer(),
                    Text(p.$3,
                        style: const TextStyle(fontWeight: FontWeight.w500)),
                  ]),
                ),
            ]),
          ),
          const SizedBox(height: 14),
          SoftCard(
            color: C.sand,
            child: Row(children: [
              const Text('Next: Asr',
                  style: TextStyle(fontWeight: FontWeight.w600)),
              const Spacer(),
              const Text('1h 30m left', style: TextStyle(color: C.muted)),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                    color: C.night, borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.hourglass_bottom,
                    color: C.tan, size: 20),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}
