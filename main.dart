
import 'package:flutter/material.dart';

void main() => runApp(const SoulArabApp());

const purple = Color(0xFF8B5CF6);
const pink = Color(0xFFFF4F91);
const dark = Color(0xFF100D1B);
const panel = Color(0xFF211B30);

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
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int index = 0;
  int coins = 5000;
  String vip = 'VIP 0';

  void addCoins(int amount) {
    setState(() => coins += amount);
  }

  void open(Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  void notice(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      DiscoverPage(coins: coins),
      const MessagesPage(),
      const FriendsPage(),
      ProfilePage(
        coins: coins,
        vip: vip,
        onOwner: () => open(const OwnerPage()),
        onCoins: () => open(CoinsPage(
          coins: coins,
          onAdd: addCoins,
        )),
        onVip: () => open(VipPage(
          vip: vip,
          onSelect: (value) => setState(() => vip = value),
        )),
      ),
    ];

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
          actions: [
            IconButton(
              icon: const Icon(Icons.notifications_none),
              onPressed: () => notice('لا توجد إشعارات جديدة'),
            ),
          ],
        ),
        body: IndexedStack(
          index: index,
          children: pages,
        ),
        bottomNavigationBar: NavigationBar(
          backgroundColor: panel,
          selectedIndex: index,
          indicatorColor: purple.withOpacity(.25),
          onDestinationSelected: (v) =>
              setState(() => index = v),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              label: 'اكتشف',
            ),
            NavigationDestination(
              icon: Icon(Icons.chat_outlined),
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
  final int coins;
  const DiscoverPage({super.key, required this.coins});

  final rooms = const [
    ['سهرة الأصدقاء', '🎉', '24'],
    ['قهوة الصباح', '☕', '16'],
    ['مساحة المواهب', '🎤', '32'],
    ['عالم الموسيقى', '🎵', '18'],
    ['أصدقاء العرب', '🌍', '41'],
    ['ليالي السمر', '🌙', '27'],
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [purple, Color(0xFF3B1D66), pink],
            ),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'أهلاً بك في SoulArab',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'عالمك العربي للتواصل والصداقة والمواهب',
              ),
              const SizedBox(height: 16),
              Text('💎 رصيدك: $coins كوينز'),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          'الغرف الصوتية',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        ...rooms.map((room) => Card(
          color: panel,
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: purple.withOpacity(.2),
              child: Text(
                room[1],
                style: const TextStyle(fontSize: 24),
              ),
            ),
            title: Text(
              room[0],
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('👥 ${room[2]} متصل'),
            trailing: const Icon(
              Icons.headphones,
              color: pink,
            ),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => RoomPage(name: room[0]),
              ),
            ),
          ),
        )),
      ],
    );
  }
}

class RoomPage extends StatelessWidget {
  final String name;
  const RoomPage({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.headphones,
              size: 85,
              color: purple,
            ),
            const SizedBox(height: 15),
            Text(name, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 12),
            const Text('غرفة صوتية تجريبية'),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.exit_to_app),
              label: const Text('مغادرة الغرفة'),
            ),
          ],
        ),
      ),
    );
  }
}

class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key});

  @override
  Widget build(BuildContext context) => const Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.forum_outlined, size: 75, color: purple),
        SizedBox(height: 15),
        Text(
          'الرسائل الخاصة',
          style: TextStyle(fontSize: 24),
        ),
        Text('ستظهر محادثاتك هنا'),
      ],
    ),
  );
}

class FriendsPage extends StatelessWidget {
  const FriendsPage({super.key});

  @override
  Widget build(BuildContext context) => const Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.people, size: 75, color: purple),
        SizedBox(height: 15),
        Text('الأصدقاء', style: TextStyle(fontSize: 24)),
        Text('قائمة أصدقائك'),
      ],
    ),
  );
}

class ProfilePage extends StatelessWidget {
  final int coins;
  final String vip;
  final VoidCallback onOwner;
  final VoidCallback onCoins;
  final VoidCallback onVip;

  const ProfilePage({
    super.key,
    required this.coins,
    required this.vip,
    required this.onOwner,
    required this.onCoins,
    required this.onVip,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const SizedBox(height: 15),
        const CircleAvatar(
          radius: 48,
          backgroundColor: purple,
          child: Icon(Icons.person, size: 55),
        ),
        const SizedBox(height: 12),
        const Center(
          child: Text(
            'حساب SoulArab',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Center(child: Text(vip)),
        const SizedBox(height: 8),
        Center(child: Text('💎 $coins كوينز')),
        const SizedBox(height: 25),
        OptionTile(
          icon: Icons.workspace_premium,
          title: 'عضوية VIP',
          onTap: onVip,
        ),
        OptionTile(
          icon: Icons.account_balance_wallet,
          title: 'محفظة الكوينزات',
          onTap: onCoins,
        ),
        const OptionTile(
          icon: Icons.card_giftcard,
          title: 'الهدايا',
        ),
        const OptionTile(
          icon: Icons.settings,
          title: 'الإعدادات',
        ),
        const OptionTile(
          icon: Icons.security,
          title: 'الخصوصية والأمان',
        ),
        const SizedBox(height: 15),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: purple,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.all(16),
          ),
          onPressed: onOwner,
          icon: const Icon(Icons.admin_panel_settings),
          label: const Text('غرفة المالك والإدارة'),
        ),
      ],
    );
  }
}

class OptionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;

  const OptionTile({
    super.key,
    required this.icon,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: panel,
      child: ListTile(
        leading: Icon(icon, color: purple),
        title: Text(title),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 15,
        ),
        onTap: onTap ?? () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('$title: قيد التجهيز'),
            ),
          );
        },
      ),
    );
  }
}

class VipPage extends StatelessWidget {
  final String vip;
  final ValueChanged<String> onSelect;

  const VipPage({
    super.key,
    required this.vip,
    required this.onSelect,
  });

  final levels = const [
    ['VIP 1', 'مظهر مميز ولقب خاص'],
    ['VIP 2', 'إطار صورة وامتيازات إضافية'],
    ['VIP 3', 'هدايا وخصائص حصرية'],
    ['VIP 4', 'مميزات متقدمة'],
    ['VIP 5', 'عضوية مميزة جداً'],
    ['VIP 6', 'أعلى مستويات العضوية'],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('عضويات VIP')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Icon(
            Icons.workspace_premium,
            size: 75,
            color: pink,
          ),
          const Center(child: Text('اختر مستوى VIP')),
          const SizedBox(height: 18),
          ...levels.map((level) => Card(
            color: panel,
            child: ListTile(
              leading: const Icon(
                Icons.diamond,
                color: pink,
              ),
              title: Text(level[0]),
              subtitle: Text(level[1]),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'ترقية VIP تحتاج تفعيل الدفع والتحقق من الحساب.',
                    ),
                  ),
                );
              },
            ),
          )),
          Center(child: Text('مستواك الحالي: $vip')),
        ],
      ),
    );
  }
}

class CoinsPage extends StatelessWidget {
  final int coins;
  final ValueChanged<int> onAdd;

  const CoinsPage({
    super.key,
    required this.coins,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    final packages = [1000, 5000, 10000, 50000, 100000];

    return Scaffold(
      appBar: AppBar(
        title: const Text('محفظة الكوينزات'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [purple, pink],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                const Icon(Icons.diamond, size: 55),
                const Text('رصيدك الحالي'),
                Text(
                  '$coins',
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'باقات الكوينزات',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          ...packages.map((amount) => Card(
            color: panel,
            child: ListTile(
              leading: const Icon(
                Icons.diamond,
                color: pink,
              ),
              title: Text('$amount كوينز'),
              subtitle: const Text('باقة تجريبية'),
              trailing: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'الشراء الحقيقي يحتاج ربط بوابة دفع.',
                      ),
                    ),
                  );
                },
                child: const Text('شراء'),
              ),
            ),
          )),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () {
              onAdd(100);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('أضيفت 100 كوينز للاختبار'),
                ),
              );
            },
            child: const Text('إضافة 100 كوينز للاختبار'),
          ),
        ],
      ),
    );
  }
}

class OwnerPage extends StatelessWidget {
  const OwnerPage({super.key});

  final sections = const [
    ['غرفة المالك الخاصة', Icons.diamond],
    ['غرفة الإدارة والمشرفين', Icons.admin_panel_settings],
    ['المستخدمون والصلاحيات', Icons.people],
    ['VIP ومستويات العضوية', Icons.workspace_premium],
    ['الكوينزات والمحافظ', Icons.monetization_on],
    ['الهدايا والتحويلات', Icons.card_giftcard],
    ['الوكلاء والوكالات', Icons.business],
    ['نسب الأرباح والمكافآت', Icons.payments],
    ['مراقبة المخالفات والحظر', Icons.gavel],
    ['إدارة الغرف الصوتية', Icons.headphones],
    ['الدول وطرق الدفع', Icons.public],
    ['تقارير المنصة', Icons.analytics],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('مركز إدارة SoulArab'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [purple, pink],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.admin_panel_settings,
                  size: 45,
                ),
                SizedBox(height: 10),
                Text(
                  'لوحة المالك',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('التحكم بإدارة منصة SoulArab'),
              ],
            ),
          ),
          const SizedBox(height: 15),
          ...sections.map((section) => Card(
            color: panel,
            child: ListTile(
              leading: Icon(
                section[1] as IconData,
                color: pink,
              ),
              title: Text(section[0] as String),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                size: 15,
              ),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ManagementPage(
                    title: section[0] as String,
                  ),
                ),
              ),
            ),
          )),
          const SizedBox(height: 15),
          const Text(
            'هذه لوحة واجهة تجريبية. يلزم خادم آمن للتحقق من هوية المالك وصلاحيات الإدارة.',
            style: TextStyle(color: Colors.orange),
          ),
        ],
      ),
    );
  }
}

class ManagementPage extends StatelessWidget {
  final String title;

  const ManagementPage({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.settings_suggest,
                size: 75,
                color: purple,
              ),
              const SizedBox(height: 15),
              Text(
                title,
                style: const TextStyle(fontSize: 23),
              ),
              const SizedBox(height: 12),
              const Text(
                'هذا القسم جاهز لتوصيل وظائف الإدارة وقاعدة البيانات.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
