
import 'package:flutter/material.dart';

void main() {
  runApp(const SoulArabApp());
}

const Color purple = Color(0xFF8B5CF6);
const Color dark = Color(0xFF100D1B);
const Color pink = Color(0xFFFF4F91);

class SoulArabApp extends StatelessWidget {
  const SoulArabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SoulArab',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selected = 0;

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
        appBar: AppBar(
          backgroundColor: dark,
          title: const Text(
            'SoulArab',
            style: TextStyle(
              color: pink,
              fontWeight: FontWeight.bold,
              fontSize: 25,
            ),
          ),
          actions: const [
            Icon(Icons.notifications_none, color: Colors.white),
            SizedBox(width: 18),
          ],
        ),
        body: pages[selected],
        bottomNavigationBar: NavigationBar(
          backgroundColor: const Color(0xFF1D182B),
          selectedIndex: selected,
          indicatorColor: purple.withOpacity(0.25),
          onDestinationSelected: (value) {
            setState(() => selected = value);
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon: Icon(Icons.explore, color: purple),
              label: 'اكتشف',
            ),
            NavigationDestination(
              icon: Icon(Icons.chat_bubble_outline),
              label: 'الرسائل',
            ),
            NavigationDestination(
              icon: Icon(Icons.people_outline),
              label: 'الأصدقاء',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              label: 'حسابي',
            ),
          ],
        ),
      ),
    );
  }
}

class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});

  final rooms = const [
    ['سهرة الأصدقاء', 'غرفة للتعارف والدردشة', '🎉', '24'],
    ['قهوة الصباح', 'تعارف وأحاديث جميلة', '☕', '16'],
    ['مساحة المواهب', 'غنّ وشارك موهبتك', '🎤', '32'],
    ['عالم الموسيقى', 'استمتع بالأغاني والأصوات', '🎵', '18'],
    ['أصدقاء العرب', 'تواصل مع أصدقاء من كل بلد', '🌍', '41'],
    ['ليالي السمر', 'أجمل السهرات العربية', '🌙', '27'],
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [purple, Color(0xFF3B1D66), pink],
            ),
            borderRadius: BorderRadius.circular(22),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('أهلاً بك في SoulArab',
                  style: TextStyle(fontSize: 23,
                      fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text('عالمك العربي للتواصل والصداقة والمواهب'),
              SizedBox(height: 15),
              Text('اكتشف غرفاً جديدة وتعرّف على أصدقاء'),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const Text('الغرف الصوتية',
            style: TextStyle(fontSize: 21,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        ...rooms.map((room) => Card(
          color: const Color(0xFF211B30),
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18)),
          child: ListTile(
            contentPadding: const EdgeInsets.all(12),
            leading: CircleAvatar(
              radius: 27,
              backgroundColor: purple.withOpacity(0.2),
              child: Text(room[2],
                  style: const TextStyle(fontSize: 25)),
            ),
            title: Text(room[0],
                style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('${room[1]}\n👥 ${room[3]} متصل'),
            isThreeLine: true,
            trailing: const Icon(Icons.headphones, color: pink),
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('الغرف الصوتية الحقيقية قيد التطوير'),
              ),
            ),
          ),
        )),
      ],
    );
  }
}

class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.forum_outlined, size: 75, color: purple),
          SizedBox(height: 15),
          Text('رسائلك الخاصة',
              style: TextStyle(fontSize: 23,
                  fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('ستظهر محادثاتك هنا'),
        ],
      ),
    );
  }
}

class FriendsPage extends StatelessWidget {
  const FriendsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.people_alt_outlined, size: 75, color: purple),
          SizedBox(height: 15),
          Text('الأصدقاء',
              style: TextStyle(fontSize: 23,
                  fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('قائمة أصدقائك ستظهر هنا'),
        ],
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 20),
        const CircleAvatar(
          radius: 48,
          backgroundColor: purple,
          child: Icon(Icons.person, size: 55),
        ),
        const SizedBox(height: 14),
        const Center(
          child: Text('حساب SoulArab',
              style: TextStyle(fontSize: 23,
                  fontWeight: FontWeight.bold)),
        ),
        const SizedBox(height: 25),
        const ProfileOption(icon: Icons.wallet,
            title: 'محفظة الكوينزات'),
        const ProfileOption(icon: Icons.card_giftcard,
            title: 'الهدايا'),
        const ProfileOption(icon: Icons.settings,
            title: 'الإعدادات'),
        const ProfileOption(icon: Icons.security,
            title: 'الخصوصية والأمان'),
        const SizedBox(height: 25),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: purple,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.all(16),
          ),
          icon: const Icon(Icons.admin_panel_settings),
          label: const Text('لوحة إدارة المالك'),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const OwnerDashboardPage(),
              ),
            );
          },
        ),
      ],
    );
  }
}

class ProfileOption extends StatelessWidget {
  final IconData icon;
  final String title;

  const ProfileOption({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF211B30),
      child: ListTile(
        leading: Icon(icon, color: purple),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 15),
      ),
    );
  }
}

class OwnerDashboardPage extends StatelessWidget {
  const OwnerDashboardPage({super.key});

  final sections = const [
    ['المستخدمون والصلاحيات', Icons.people],
    ['الوكلاء والوكالات', Icons.business],
    ['الكوينزات والمحفظة', Icons.monetization_on],
    ['المدفوعات والأرباح', Icons.payments],
    ['مراقبة المخالفات والحظر', Icons.gavel],
    ['إدارة الغرف الصوتية', Icons.headphones],
    ['مستويات الوكالات والمكافآت', Icons.emoji_events],
    ['إعدادات المنصة والدول', Icons.public],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إدارة SoulArab'),
        backgroundColor: const Color(0xFF211B30),
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [purple, Color(0xFF41216A)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.admin_panel_settings, size: 40),
                  SizedBox(height: 12),
                  Text('لوحة المالك',
                      style: TextStyle(fontSize: 25,
                          fontWeight: FontWeight.bold)),
                  Text('مركز إدارة منصة SoulArab'),
                ],
              ),
            ),
            const SizedBox(height: 20),
            ...sections.map((section) => Card(
              color: const Color(0xFF211B30),
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: Icon(section[1] as IconData,
                    color: pink, size: 28),
                title: Text(section[0] as String),
                trailing: const Icon(Icons.arrow_forward_ios,
                    size: 15),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'قسم ${section[0]}: يحتاج إلى ربط قاعدة البيانات',
                      ),
                    ),
                  );
                },
              ),
            )),
            const SizedBox(height: 15),
            const Text(
              'تنبيه: هذه لوحة واجهة تجريبية. حماية صلاحيات المالك '
              'والتحكم الفعلي بالمستخدمين والأموال تتطلب خادماً آمناً.',
              style: TextStyle(color: Colors.orange, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
