import 'package:flutter/material.dart';

void main() => runApp(const SoulArabApp());

const Color ink = Color(0xFF10101A);
const Color panel = Color(0xFF1B1A29);
const Color violet = Color(0xFF9B7BFF);
const Color pink = Color(0xFFFF70B8);

class SoulArabApp extends StatelessWidget {
  const SoulArabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SoulArab',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: ink,
        colorScheme: const ColorScheme.dark(
          primary: violet,
          secondary: pink,
          surface: panel,
        ),
        useMaterial3: true,
        fontFamily: 'Arial',
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;
  final pages = const [
    DiscoverPage(),
    MessagesPage(),
    FriendsPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(child: pages[index]),
        bottomNavigationBar: NavigationBar(
          backgroundColor: panel,
          indicatorColor: violet.withOpacity(.22),
          selectedIndex: index,
          onDestinationSelected: (value) => setState(() => index = value),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.explore_outlined), selectedIcon: Icon(Icons.explore), label: 'اكتشف'),
            NavigationDestination(icon: Icon(Icons.chat_bubble_outline), selectedIcon: Icon(Icons.chat_bubble), label: 'الرسائل'),
            NavigationDestination(icon: Icon(Icons.people_outline), selectedIcon: Icon(Icons.people), label: 'الأصدقاء'),
            NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'حسابي'),
          ],
        ),
      ),
    );
  }
}

class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 24),
      children: [
        Row(children: [
          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('SoulArab', style: TextStyle(fontSize: 27, fontWeight: FontWeight.w900, letterSpacing: .3)),
            SizedBox(height: 3),
            Text('صوتك.. عالمك.. أصدقاؤك', style: TextStyle(color: Colors.white60)),
          ])),
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_rounded, size: 27)),
          const CircleAvatar(backgroundColor: violet, child: Icon(Icons.person, color: Colors.white)),
        ]),
        const SizedBox(height: 22),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: const LinearGradient(colors: [Color(0xFF6548B8), Color(0xFFB34E91)], begin: Alignment.topRight, end: Alignment.bottomLeft),
          ),
          child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('أهلاً بك في عالم SoulArab', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text('اكتشف مجتمعات جديدة، وشارك صوتك مع أصدقاء من كل مكان.'),
            SizedBox(height: 15),
            Row(children: [Icon(Icons.graphic_eq), SizedBox(width: 7), Text('اكتشف الغرف النشطة')]),
          ]),
        ),
        const SizedBox(height: 24),
        const SectionTitle(title: 'الغرف الصوتية', action: 'عرض الكل'),
        const SizedBox(height: 12),
        const RoomCard(title: 'سهرة الأصدقاء 🎙️', subtitle: 'دردشة • موسيقى • تعارف', members: '128', seats: '16 مقعداً', color: Color(0xFF6548B8)),
        const RoomCard(title: 'قهوة الصباح ☕', subtitle: 'حوارات وأصدقاء جدد', members: '76', seats: '16 مقعداً', color: Color(0xFF285F75)),
        const RoomCard(title: 'مساحة المواهب ⭐', subtitle: 'غناء • شعر • تحديات', members: '54', seats: '16 مقعداً', color: Color(0xFF8A456C)),
        const SizedBox(height: 20),
        const SectionTitle(title: 'نشاط المجتمع', action: 'المزيد'),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(18)),
          child: const Row(children: [
            CircleAvatar(backgroundColor: Color(0xFF3B315B), child: Icon(Icons.auto_awesome, color: violet)),
            SizedBox(width: 12),
            Expanded(child: Text('قريباً: منشورات المجتمع والتحديات اليومية', style: TextStyle(fontWeight: FontWeight.w600))),
          ]),
        ),
      ],
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  final String action;
  const SectionTitle({super.key, required this.title, required this.action});
  @override
  Widget build(BuildContext context) => Row(children: [
    Expanded(child: Text(title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold))),
    Text(action, style: const TextStyle(color: violet, fontWeight: FontWeight.w600)),
  ]);
}

class RoomCard extends StatelessWidget {
  final String title, subtitle, members, seats;
  final Color color;
  const RoomCard({super.key, required this.title, required this.subtitle, required this.members, required this.seats, required this.color});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 11),
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: panel,
      borderRadius: BorderRadius.circular(19),
      border: Border.all(color: Colors.white.withOpacity(.06)),
    ),
    child: Row(children: [
      Container(width: 54, height: 54, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16)), child: const Icon(Icons.mic, size: 27)),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 4),
        Text(subtitle, style: const TextStyle(color: Colors.white60, fontSize: 12)),
        const SizedBox(height: 7),
        Row(children: [const Icon(Icons.people_alt_outlined, size: 14, color: violet), const SizedBox(width: 4), Text(members, style: const TextStyle(fontSize: 11, color: Colors.white70)), const SizedBox(width: 12), const Icon(Icons.event_seat_outlined, size: 14, color: pink), const SizedBox(width: 4), Text(seats, style: const TextStyle(fontSize: 11, color: Colors.white70))]),
      ])),
      const Icon(Icons.arrow_back_ios_new, size: 15, color: Colors.white54),
    ]),
  );
}

class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key});
  @override
  Widget build(BuildContext context) => const SimplePage(icon: Icons.chat_bubble_outline, title: 'الرسائل', subtitle: 'ستظهر محادثاتك الخاصة هنا بعد تسجيل الدخول وربط الخدمة.');
}

class FriendsPage extends StatelessWidget {
  const FriendsPage({super.key});
  @override
  Widget build(BuildContext context) => const SimplePage(icon: Icons.people_outline, title: 'الأصدقاء', subtitle: 'ابحث عن أصدقاء جدد وتابع نشاط مجتمعك.');
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) => const SimplePage(icon: Icons.account_circle_outlined, title: 'حسابي', subtitle: 'ملفك الشخصي ومحفظتك وإعدادات الحساب ستظهر هنا.');
}

class SimplePage extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  const SimplePage({super.key, required this.icon, required this.title, required this.subtitle});
  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(30),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 62, color: violet),
        const SizedBox(height: 18),
        Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 9),
        Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white60, height: 1.5)),
      ]),
    ),
  );
}
