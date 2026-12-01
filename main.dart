
class VipPage extends StatelessWidget {
  final String vip;
  final ValueChanged<String> onSelect;

  const VipPage({
    super.key,
    required this.vip,
    required this.onSelect,
  });

  final List<List<String>> levels = const [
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
      appBar: AppBar(
        title: const Text('عضويات VIP'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Icon(
            Icons.workspace_premium,
            size: 75,
            color: pink,
          ),
          const Center(
            child: Text(
              'اختر مستوى VIP',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 18),

          ...levels.map((level) {
            final selected = vip == level[0];

            return Card(
              color: selected ? purple.withOpacity(.25) : panel,
              child: ListTile(
                leading: const Icon(
                  Icons.diamond,
                  color: pink,
                ),
                title: Text(
                  level[0],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(level[1]),
                trailing: selected
                    ? const Icon(
                        Icons.check_circle,
                        color: Colors.green,
                      )
                    : const Icon(Icons.arrow_forward_ios),

                onTap: () {
                  onSelect(level[0]);

                  Navigator.pop(context);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'تم اختيار ${level[0]}',
                      ),
                    ),
                  );
                },
              ),
            );
          }),

          const SizedBox(height: 15),

          Center(
            child: Text(
              'مستواك الحالي: $vip',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: pink,
              ),
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            'ملاحظة: تفعيل العضويات المدفوعة يحتاج إلى ربط نظام دفع والتحقق من عملية الشراء.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.orange),
          ),
        ],
      ),
    );
  }
}
