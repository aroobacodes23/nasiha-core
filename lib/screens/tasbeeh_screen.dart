import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class TasbeehScreen extends StatefulWidget {
  const TasbeehScreen({super.key});
  @override
  State<TasbeehScreen> createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen> {
  static const _dhikr = ['SubhanAllah', 'Alhamdulillah', 'Allahu Akbar'];
  int _count = 0;
  final int _goal = 99;

  String get _current => _dhikr[_count == 0 ? 0 : ((_count - 1) ~/ 33) % 3];

  void _tap() {
    HapticFeedback.lightImpact();
    setState(() => _count++);
  }

  @override
  Widget build(BuildContext context) {
    final filled = _count == 0 ? 0 : (_count % 33 == 0 ? 33 : _count % 33);
    return NasihaPage(
      title: 'Tasbeeh',
      actions: const [
        Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.settings_outlined)),
      ],
      body: Column(children: [
        Expanded(
          child: Center(
            child: GestureDetector(
              onTap: _tap,
              behavior: HitTestBehavior.opaque,
              child: SizedBox(
                width: 320,
                height: 320,
                child: CustomPaint(
                  painter: _BeadPainter(filled),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('$_count', style: serif(76, weight: FontWeight.w500)),
                        Text(_current, style: serif(18)),
                        const SizedBox(height: 6),
                        const Text('Tap to count',
                            style: TextStyle(color: C.muted, fontSize: 12)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: const EdgeInsets.only(right: 24),
            child: IconButton.filled(
              style: IconButton.styleFrom(backgroundColor: C.card),
              onPressed: () => setState(() => _count = 0),
              icon: const Icon(Icons.refresh, color: C.brown),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: SoftCard(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _stat('$_count', 'Count'),
                _stat('${_count ~/ 33}', 'Rounds'),
                _stat('$_goal', 'Goal'),
              ],
            ),
          ),
        ),
      ]),
    );
  }

  Widget _stat(String v, String l) => Column(children: [
        Text(v, style: serif(24)),
        Text(l, style: const TextStyle(color: C.muted, fontSize: 12)),
      ]);
}

/// Draws the circle of 33 beads; the first [filled] beads are highlighted.
class _BeadPainter extends CustomPainter {
  final int filled;
  _BeadPainter(this.filled);

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2 - 18;
    for (var i = 0; i < 33; i++) {
      final angle = -pi / 2 + 2 * pi * i / 33;
      final pos = center + Offset(cos(angle), sin(angle)) * radius;
      final paint = Paint()
        ..color = i < filled ? C.tan : const Color(0xFFE9D9C3);
      canvas.drawCircle(pos, 12, paint);
      if (i == filled && filled < 33) {
        canvas.drawCircle(pos, 13,
            Paint()..color = C.night..style = PaintingStyle.stroke..strokeWidth = 2);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _BeadPainter old) => old.filled != filled;
}
