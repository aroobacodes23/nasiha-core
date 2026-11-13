import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import 'welcome_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const items = <(IconData, String)>[
      (Icons.bar_chart, 'My Stats'),
      (Icons.bookmark_border, 'Bookmarks'),
      (Icons.notifications_none, 'Reminders'),
      (Icons.settings_outlined, 'Settings'),
      (Icons.help_outline, 'Help & Support'),
      (Icons.info_outline, 'About Nasiha'),
    ];

    return NasihaPage(
      title: 'Profile',
      actions: const [
        Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.settings_outlined)),
      ],
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Row(children: [
            CircleAvatar(
              radius: 36,
              backgroundColor: C.tan,
              child: Text('A', style: serif(30, weight: FontWeight.w600)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Ayesha', style: serif(24, weight: FontWeight.w600)),
                  const Text('ayesha@email.com',
                      style: TextStyle(color: C.muted, fontSize: 13)),
                ],
              ),
            ),
            const Icon(Icons.edit_outlined, size: 20),
          ]),
          const SizedBox(height: 22),
          SoftCard(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Column(children: [
              for (var i = 0; i < items.length; i++) ...[
                ListTile(
                  leading: Icon(items[i].$1, color: C.gold),
                  title: Text(items[i].$2, style: const TextStyle(fontSize: 14)),
                  trailing: const Icon(Icons.chevron_right, color: C.muted),
                  onTap: () {},
                ),
                if (i < items.length - 1)
                  const Divider(height: 1, indent: 16, endIndent: 16),
              ],
            ]),
          ),
          const SizedBox(height: 22),
          SizedBox(
            height: 52,
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: C.brown,
                side: const BorderSide(color: C.gold),
                shape: const StadiumBorder(),
              ),
              onPressed: () {
                // TODO: FirebaseAuth.instance.signOut()
                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const WelcomeScreen()),
                    (_) => false);
              },
              icon: const Icon(Icons.logout),
              label: const Text('Log out'),
            ),
          ),
        ],
      ),
    );
  }
}
