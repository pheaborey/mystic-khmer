import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/reading.dart';
import 'services/app_store.dart';
import 'services/reading_engine.dart';

const navy = Color(0xFF14283F);
const deepNavy = Color(0xFF0D1B2A);
const gold = Color(0xFFC6A15B);
const cream = Color(0xFFFAF7F0);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  runApp(MysticKhmerApp(store: AppStore(prefs)));
}

class MysticKhmerApp extends StatelessWidget {
  const MysticKhmerApp({super.key, required this.store});
  final AppStore store;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: store,
        builder: (context, _) => MaterialApp(
          title: 'MYSTIC KHMER',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            scaffoldBackgroundColor: cream,
            colorScheme: ColorScheme.fromSeed(seedColor: gold, primary: navy, secondary: gold, surface: cream),
            appBarTheme: const AppBarTheme(backgroundColor: navy, foregroundColor: cream),
            cardTheme: CardThemeData(color: Colors.white, elevation: 1, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
            inputDecorationTheme: InputDecorationTheme(
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
              filled: true,
              fillColor: Colors.white,
            ),
          ),
          home: MainShell(store: store),
        ),
      );
}

String tr(AppStore s, String key) {
  final maps = <String, Map<String, String>>{
    'km': {
      'home': 'ទំព័រដើម', 'discover': 'ស្វែងយល់', 'history': 'ប្រវត្តិ', 'profile': 'គណនី',
      'welcome': 'សូមស្វាគមន៍មកកាន់ MYSTIC KHMER', 'daily': 'ការឆ្លុះបញ្ចាំងប្រចាំថ្ងៃ',
      'categories': 'មុខងារសំខាន់ៗ', 'read': 'បង្កើតការអាន', 'save': 'រក្សាទុក',
      'name': 'ឈ្មោះ', 'birth': 'ថ្ងៃខែឆ្នាំកំណើត', 'time': 'ម៉ោងកំណើត', 'place': 'ទីកន្លែងកំណើត',
      'gender': 'ភេទ (ជាជម្រើស)', 'male': 'ប្រុស', 'female': 'ស្រី', 'other': 'ផ្សេងៗ', 'unknown': 'មិនដឹង',
      'profileTitle': 'ព័ត៌មានផ្ទាល់ខ្លួន', 'empty': 'មិនទាន់មានប្រវត្តិអាន', 'disclaimer': 'សម្រាប់វប្បធម៌ និងការកម្សាន្តប៉ុណ្ណោះ មិនមែនជាការព្យាករណ៍វិទ្យាសាស្ត្រទេ។',
      'saved': 'បានរក្សាទុក', 'delete': 'លុប', 'language': 'ភាសា', 'premium': 'Premium', 'search': 'ស្វែងរកមុខងារ',
      'favorites': 'ចំណូលចិត្ត', 'all': 'ទាំងអស់', 'settings': 'ការកំណត់', 'export': 'នាំចេញទិន្នន័យ',
      'reset': 'លុបទិន្នន័យក្នុងទូរស័ព្ទ', 'cancel': 'បោះបង់', 'confirm': 'បញ្ជាក់', 'otherName': 'ឈ្មោះមនុស្សទី២',
      'focus': 'ប្រធានបទដែលចង់កែលម្អ', 'room': 'ប្រភេទបន្ទប់', 'direction': 'ទិសដៅ (ជាជម្រើស)',
      'notes': 'កំណត់សម្គាល់អំពីបាតដៃ', 'date': 'ជ្រើសរើសកាលបរិច្ឆេទ', 'purpose': 'គោលបំណង',
      'element': 'ជ្រើសរើសធាតុ', 'result': 'លទ្ធផល', 'profileHint': 'បញ្ចូលថ្ងៃកំណើត ដើម្បីប្រើមុខងារដែលទាក់ទងនឹងថ្ងៃខែឆ្នាំកំណើត។',
      'upgrade': 'មុខងារកំពុងអភិវឌ្ឍ', 'premiumText': 'Premium នឹងបន្ថែមការអានស៊ីជម្រៅ ការរក្សាទុកច្រើន និងសេវាកម្ម AI បន្ទាប់ពីការតភ្ជាប់ Backend និងប្រព័ន្ធទូទាត់។',
      'noPurchase': 'ការទូទាត់មិនទាន់បានភ្ជាប់ទេ។', 'copied': 'បានចម្លងទៅ Clipboard', 'share': 'ចម្លងលទ្ធផល',
      'clearConfirm': 'តើអ្នកចង់លុបប្រវត្តិទាំងអស់មែនទេ?', 'profileSaved': 'បានរក្សាទុកព័ត៌មានផ្ទាល់ខ្លួន',
    },
    'en': {
      'home': 'Home', 'discover': 'Discover', 'history': 'History', 'profile': 'Profile',
      'welcome': 'Welcome to MYSTIC KHMER', 'daily': 'Daily reflection', 'categories': 'Explore categories',
      'read': 'Generate reading', 'save': 'Save reading', 'name': 'Full name', 'birth': 'Date of birth',
      'time': 'Time of birth', 'place': 'Place of birth', 'gender': 'Gender (optional)', 'male': 'Male',
      'female': 'Female', 'other': 'Other', 'unknown': 'Unknown', 'profileTitle': 'Personal information',
      'empty': 'No readings saved yet', 'disclaimer': 'For cultural reflection and entertainment only; not a scientific prediction.',
      'saved': 'Saved', 'delete': 'Delete', 'language': 'Language', 'premium': 'Premium', 'search': 'Search features',
      'favorites': 'Favorites', 'all': 'All', 'settings': 'Settings', 'export': 'Export my data',
      'reset': 'Delete local app data', 'cancel': 'Cancel', 'confirm': 'Confirm', 'otherName': 'Second person name',
      'focus': 'Topic to improve', 'room': 'Room type', 'direction': 'Direction (optional)', 'notes': 'Palm observation notes',
      'date': 'Choose a date', 'purpose': 'Purpose', 'element': 'Choose an element', 'result': 'Result',
      'profileHint': 'Add your birth date to use birth-date based features.', 'upgrade': 'Coming in a future update',
      'premiumText': 'Premium is planned to include deeper readings, expanded history and AI services after backend and payment integration.',
      'noPurchase': 'Payments are not connected in this build.', 'copied': 'Copied to clipboard', 'share': 'Copy result',
      'clearConfirm': 'Delete all reading history?', 'profileSaved': 'Profile saved',
    },
    'zh': {
      'home': '首页', 'discover': '发现', 'history': '历史', 'profile': '个人资料', 'welcome': '欢迎使用 MYSTIC KHMER',
      'daily': '每日反思', 'categories': '探索分类', 'read': '生成解读', 'save': '保存解读', 'name': '姓名',
      'birth': '出生日期', 'time': '出生时间', 'place': '出生地点', 'gender': '性别（可选）', 'male': '男',
      'female': '女', 'other': '其他', 'unknown': '未知', 'profileTitle': '个人信息', 'empty': '暂无保存的解读',
      'disclaimer': '仅供文化参考与娱乐，不是科学预测。', 'saved': '已保存', 'delete': '删除', 'language': '语言',
      'premium': '高级版', 'search': '搜索功能', 'favorites': '收藏', 'all': '全部', 'settings': '设置',
      'export': '导出我的数据', 'reset': '删除本地应用数据', 'cancel': '取消', 'confirm': '确认',
      'otherName': '第二个人姓名', 'focus': '希望改善的主题', 'room': '房间类型', 'direction': '方向（可选）',
      'notes': '手掌观察记录', 'date': '选择日期', 'purpose': '用途', 'element': '选择元素', 'result': '结果',
      'profileHint': '填写出生日期以使用相关功能。', 'upgrade': '未来版本推出',
      'premiumText': '连接后端和支付系统后，高级版计划提供更深入的解读、更多历史记录及 AI 服务。',
      'noPurchase': '此版本尚未连接支付。', 'copied': '已复制到剪贴板', 'share': '复制结果',
      'clearConfirm': '确定删除全部解读历史吗？', 'profileSaved': '个人资料已保存',
    },
  };
  return (maps[s.language] ?? maps['en']!)[key] ?? key;
}

class AppCategory {
  const AppCategory(this.id, this.icon, this.en, this.km, this.zh, this.description);
  final String id;
  final IconData icon;
  final String en, km, zh, description;
  String title(String lang) => lang == 'km' ? km : lang == 'zh' ? zh : en;
}

const categories = <AppCategory>[
  AppCategory('khmer', Icons.temple_buddhist, 'Khmer Astrology', 'ហោរាសាស្ត្រខ្មែរ', '高棉占星', 'Traditional Khmer-inspired reflection'),
  AppCategory('zodiac', Icons.pets, 'Chinese Zodiac', 'ឆ្នាំចិន', '中国生肖', '12 zodiac animals and cultural meanings'),
  AppCategory('elements', Icons.water_drop, 'Five Elements', 'ធាតុទាំងប្រាំ', '五行', 'Wood, Fire, Earth, Metal and Water'),
  AppCategory('love', Icons.favorite, 'Love Compatibility', 'ភាពស៊ីគ្នានៃស្នេហា', '爱情关系', 'Relationship communication reflection'),
  AppCategory('fengshui', Icons.home_work, 'Feng Shui', 'ហុងស៊ុយ', '风水', 'Traditional space and direction concepts'),
  AppCategory('palm', Icons.back_hand, 'Palmistry', 'ការអានបាតដៃ', '手相', 'Text-based observation; no image analysis'),
  AppCategory('lucky', Icons.calendar_month, 'Lucky Dates', 'ថ្ងៃល្អ', '吉日', 'Practical date planning and reflection'),
  AppCategory('numbers', Icons.tag, 'Lucky Numbers', 'លេខសំណាង', '幸运数字', 'Cultural number symbolism'),
];

class MainShell extends StatefulWidget {
  const MainShell({super.key, required this.store});
  final AppStore store;
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;
  void open(AppCategory category) => Navigator.push(context, MaterialPageRoute(builder: (_) => CategoryPage(store: widget.store, category: category)));

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(store: widget.store, onOpen: open, onProfile: () => setState(() => index = 3)),
      DiscoverPage(store: widget.store, onOpen: open),
      HistoryPage(store: widget.store),
      ProfilePage(store: widget.store),
    ];
    return Scaffold(
      body: IndexedStack(index: index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (value) => setState(() => index = value),
        destinations: [
          NavigationDestination(icon: const Icon(Icons.home_outlined), selectedIcon: const Icon(Icons.home), label: tr(widget.store, 'home')),
          NavigationDestination(icon: const Icon(Icons.explore_outlined), label: tr(widget.store, 'discover')),
          NavigationDestination(icon: const Icon(Icons.history), label: tr(widget.store, 'history')),
          NavigationDestination(icon: const Icon(Icons.person_outline), label: tr(widget.store, 'profile')),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.store, required this.onOpen, required this.onProfile});
  final AppStore store;
  final ValueChanged<AppCategory> onOpen;
  final VoidCallback onProfile;

  @override
  Widget build(BuildContext context) {
    final featured = categories.take(4).toList();
    return CustomScrollView(slivers: [
      SliverAppBar(pinned: true, expandedHeight: 145, backgroundColor: navy,
        title: const Text('MYSTIC KHMER', style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.bold)),
        flexibleSpace: FlexibleSpaceBar(background: Container(color: navy, padding: const EdgeInsets.fromLTRB(20, 72, 20, 14), alignment: Alignment.bottomLeft,
          child: Text('${tr(store, 'welcome')}${store.name.isEmpty ? '' : ' · ${store.name}'}', style: const TextStyle(color: cream, fontSize: 14)))),
      ),
      SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(width: double.infinity, padding: const EdgeInsets.all(20), decoration: BoxDecoration(gradient: const LinearGradient(colors: [navy, deepNavy]), borderRadius: BorderRadius.circular(20)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Icon(Icons.auto_awesome, color: gold, size: 30), const SizedBox(height: 10),
            Text(tr(store, 'daily'), style: const TextStyle(color: gold, fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8), Text(ReadingEngine.daily(store), style: const TextStyle(color: cream, height: 1.5)),
            const SizedBox(height: 12), Text(DateFormat('EEEE, d MMMM yyyy').format(DateTime.now()), style: TextStyle(color: cream.withValues(alpha: .7), fontSize: 11)),
            const SizedBox(height: 6), Text(tr(store, 'disclaimer'), style: TextStyle(color: cream.withValues(alpha: .7), fontSize: 10)),
          ])),
        if (!store.hasBirthDate) ...[
          const SizedBox(height: 14), Card(child: ListTile(leading: const Icon(Icons.person_add_alt_1, color: gold), title: Text(tr(store, 'profileTitle')), subtitle: Text(tr(store, 'profileHint')), trailing: const Icon(Icons.chevron_right), onTap: onProfile)),
        ],
        const SizedBox(height: 22), Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(tr(store, 'categories'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: navy)), TextButton(onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => DiscoverPage(store: store, onOpen: onOpen))), child: Text(tr(store, 'discover')))]),
        GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: featured.length, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.25), itemBuilder: (context, i) => CategoryTile(category: featured[i], language: store.language, onTap: () => onOpen(featured[i]))),
      ]))),
    ]);
  }
}

class CategoryTile extends StatelessWidget {
  const CategoryTile({super.key, required this.category, required this.language, required this.onTap});
  final AppCategory category;
  final String language;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Card(child: InkWell(borderRadius: BorderRadius.circular(18), onTap: onTap, child: Padding(padding: const EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
    Icon(category.icon, color: gold, size: 30), const Spacer(), Text(category.title(language), style: const TextStyle(fontWeight: FontWeight.bold, color: navy, fontSize: 14)), Text(category.description, style: const TextStyle(color: Colors.black54, fontSize: 10), maxLines: 2),
  ]))));
}

class DiscoverPage extends StatefulWidget {
  const DiscoverPage({super.key, required this.store, required this.onOpen});
  final AppStore store;
  final ValueChanged<AppCategory> onOpen;
  @override
  State<DiscoverPage> createState() => _DiscoverPageState();
}

class _DiscoverPageState extends State<DiscoverPage> {
  String query = '';
  @override
  Widget build(BuildContext context) {
    final filtered = categories.where((c) => c.title(widget.store.language).toLowerCase().contains(query.toLowerCase()) || c.description.toLowerCase().contains(query.toLowerCase())).toList();
    return Scaffold(appBar: AppBar(title: Text(tr(widget.store, 'discover'))), body: Column(children: [
      Padding(padding: const EdgeInsets.fromLTRB(16, 14, 16, 8), child: TextField(onChanged: (v) => setState(() => query = v), decoration: InputDecoration(prefixIcon: const Icon(Icons.search), hintText: tr(widget.store, 'search')))),
      Expanded(child: ListView.builder(padding: const EdgeInsets.all(12), itemCount: filtered.length, itemBuilder: (context, i) { final c = filtered[i]; return Card(child: ListTile(leading: CircleAvatar(backgroundColor: navy, child: Icon(c.icon, color: gold)), title: Text(c.title(widget.store.language)), subtitle: Text(c.description), trailing: const Icon(Icons.chevron_right), onTap: () => widget.onOpen(c))); })),
    ]));
  }
}

class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key, required this.store, required this.category});
  final AppStore store;
  final AppCategory category;
  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  final Map<String, String> answers = {};
  final other = TextEditingController();
  final focus = TextEditingController();
  final notes = TextEditingController();
  DateTime? chosenDate;
  Reading? result;
  bool busy = false;
  String get lang => widget.store.language;
  String get title => widget.category.title(lang);

  @override
  void dispose() { other.dispose(); focus.dispose(); notes.dispose(); super.dispose(); }

  Future<void> generate() async {
    if (widget.category.id == 'love' && other.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(lang == 'km' ? 'សូមបញ្ចូលឈ្មោះមនុស្សទី២' : 'Enter the second person name'))); return;
    }
    if (widget.category.id == 'lucky' && chosenDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(lang == 'km' ? 'សូមជ្រើសរើសកាលបរិច្ឆេទ' : 'Choose a date first'))); return;
    }
    setState(() => busy = true);
    await Future<void>.delayed(const Duration(milliseconds: 180));
    if (widget.category.id == 'love') { answers['other'] = other.text.trim(); answers['focus'] = focus.text.trim(); }
    if (widget.category.id == 'palm') answers['notes'] = notes.text.trim();
    if (chosenDate != null) answers['date'] = DateFormat('yyyy-MM-dd').format(chosenDate!);
    result = ReadingEngine.generate(store: widget.store, category: widget.category.id, answers: answers);
    if (mounted) setState(() => busy = false);
  }

  Future<void> save() async {
    if (result == null) return;
    await widget.store.addReading(result!);
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr(widget.store, 'saved'))));
  }

  Future<void> pickDate() async {
    final value = await showDatePicker(context: context, initialDate: chosenDate ?? DateTime.now(), firstDate: DateTime(2020), lastDate: DateTime(2100));
    if (value != null) setState(() => chosenDate = value);
  }

  Widget dropdown(String key, String label, List<String> options) => DropdownButtonFormField<String>(
    initialValue: answers[key], decoration: InputDecoration(labelText: label),
    items: options.map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
    onChanged: (v) => setState(() => answers[key] = v ?? ''),
  );

  @override
  Widget build(BuildContext context) {
    final isKm = lang == 'km';
    final isZh = lang == 'zh';
    return Scaffold(appBar: AppBar(title: Text(title)), body: ListView(padding: const EdgeInsets.all(18), children: [
      Icon(widget.category.icon, color: gold, size: 54), const SizedBox(height: 10), Text(widget.category.description, style: const TextStyle(color: Colors.black54)), const SizedBox(height: 18),
      if (widget.category.id == 'love') ...[
        TextField(controller: other, decoration: InputDecoration(labelText: tr(widget.store, 'otherName'))), const SizedBox(height: 12),
        TextField(controller: focus, decoration: InputDecoration(labelText: tr(widget.store, 'focus')), maxLines: 2),
      ] else if (widget.category.id == 'elements') ...[
        dropdown('element', tr(widget.store, 'element'), isKm ? ['ឈើ', 'ភ្លើង', 'ដី', 'លោហៈ', 'ទឹក'] : isZh ? ['木', '火', '土', '金', '水'] : ['Wood', 'Fire', 'Earth', 'Metal', 'Water']),
      ] else if (widget.category.id == 'fengshui') ...[
        dropdown('room', tr(widget.store, 'room'), isKm ? ['បន្ទប់គេង', 'បន្ទប់ទទួលភ្ញៀវ', 'ការិយាល័យ', 'ផ្ទះបាយ'] : isZh ? ['卧室', '客厅', '办公室', '厨房'] : ['Bedroom', 'Living room', 'Office', 'Kitchen']), const SizedBox(height: 12),
        dropdown('direction', tr(widget.store, 'direction'), ['North', 'South', 'East', 'West', 'Not sure']),
      ] else if (widget.category.id == 'palm') ...[
        TextField(controller: notes, maxLines: 4, decoration: InputDecoration(labelText: tr(widget.store, 'notes'), hintText: isKm ? 'ឧ. ខ្សែបាតដៃដែលអ្នកសង្កេតឃើញ...' : 'Describe visible features only...')),
        const SizedBox(height: 8), Text(isKm ? 'កំណែនេះមិនទាន់វិភាគរូបភាពបាតដៃទេ។' : 'This build does not analyze palm images.', style: const TextStyle(color: Colors.black54, fontSize: 12)),
      ] else if (widget.category.id == 'lucky') ...[
        OutlinedButton.icon(onPressed: pickDate, icon: const Icon(Icons.calendar_month), label: Text('${tr(widget.store, 'date')}: ${chosenDate == null ? tr(widget.store, 'unknown') : DateFormat.yMMMd().format(chosenDate!)}')),
        const SizedBox(height: 12), dropdown('purpose', tr(widget.store, 'purpose'), isKm ? ['ពិធីមង្គលការ', 'បើកអាជីវកម្ម', 'ធ្វើដំណើរ', 'ប្រជុំ', 'ផ្សេងៗ'] : isZh ? ['婚礼', '开业', '旅行', '会议', '其他'] : ['Wedding', 'Business opening', 'Travel', 'Meeting', 'Other']),
      ],
      const SizedBox(height: 16), FilledButton.icon(onPressed: busy ? null : generate, icon: const Icon(Icons.auto_awesome), label: Text(busy ? '...' : tr(widget.store, 'read'))),
      if (result != null) ...[
        const SizedBox(height: 20), Card(child: Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(tr(widget.store, 'result'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: navy)), const SizedBox(height: 12),
          SelectableText(result!.body, style: const TextStyle(height: 1.65)), const SizedBox(height: 16),
          Wrap(spacing: 8, runSpacing: 8, children: [FilledButton.tonalIcon(onPressed: save, icon: const Icon(Icons.bookmark_add), label: Text(tr(widget.store, 'save'))), OutlinedButton.icon(onPressed: () { Clipboard.setData(ClipboardData(text: result!.body)); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr(widget.store, 'copied')))); }, icon: const Icon(Icons.copy), label: Text(tr(widget.store, 'share')))]),
        ]))),
      ],
    ]));
  }
}

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key, required this.store});
  final AppStore store;
  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  bool favoritesOnly = false;
  String query = '';
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(tr(widget.store, 'history')), actions: [if (widget.store.history.isNotEmpty) IconButton(tooltip: tr(widget.store, 'delete'), onPressed: _confirmClear, icon: const Icon(Icons.delete_sweep))]),
    body: AnimatedBuilder(animation: widget.store, builder: (context, _) {
      final items = widget.store.history.where((r) => (!favoritesOnly || r.isFavorite) && (r.title.toLowerCase().contains(query.toLowerCase()) || r.body.toLowerCase().contains(query.toLowerCase()))).toList();
      return Column(children: [
        Padding(padding: const EdgeInsets.fromLTRB(14, 12, 14, 6), child: TextField(onChanged: (v) => setState(() => query = v), decoration: InputDecoration(prefixIcon: const Icon(Icons.search), hintText: tr(widget.store, 'search')))),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 14), child: SegmentedButton<bool>(segments: [ButtonSegment(value: false, label: Text(tr(widget.store, 'all'))), ButtonSegment(value: true, label: Text('${tr(widget.store, 'favorites')} (${widget.store.favoriteCount})'))], selected: {favoritesOnly}, onSelectionChanged: (v) => setState(() => favoritesOnly = v.first))),
        Expanded(child: items.isEmpty ? Center(child: Text(tr(widget.store, 'empty'))) : ListView.builder(padding: const EdgeInsets.all(12), itemCount: items.length, itemBuilder: (context, i) {
          final reading = items[i];
          return Card(child: ListTile(
            title: Text(reading.title), subtitle: Text('${reading.createdAt}\n${reading.body}', maxLines: 2, overflow: TextOverflow.ellipsis), isThreeLine: true,
            leading: const Icon(Icons.auto_awesome, color: gold),
            trailing: PopupMenuButton<String>(onSelected: (v) { if (v == 'favorite') widget.store.toggleFavorite(reading.id); if (v == 'delete') widget.store.deleteReading(reading.id); if (v == 'copy') { Clipboard.setData(ClipboardData(text: reading.body)); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr(widget.store, 'copied')))); } }, itemBuilder: (_) => [PopupMenuItem(value: 'favorite', child: Text(reading.isFavorite ? 'Remove favorite' : 'Add favorite')), PopupMenuItem(value: 'copy', child: Text(tr(widget.store, 'share'))), PopupMenuItem(value: 'delete', child: Text(tr(widget.store, 'delete')))]),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ReadingDetailPage(store: widget.store, readingId: reading.id))),
          ));
        })),
      ]);
    }),
  );

  Future<void> _confirmClear() async {
    final yes = await showDialog<bool>(context: context, builder: (ctx) => AlertDialog(title: Text(tr(widget.store, 'clearConfirm')), actions: [TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr(widget.store, 'cancel'))), FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr(widget.store, 'confirm')))]));
    if (yes == true) await widget.store.clearHistory();
  }
}

class ReadingDetailPage extends StatelessWidget {
  const ReadingDetailPage({super.key, required this.store, required this.readingId});
  final AppStore store;
  final String readingId;
  @override
  Widget build(BuildContext context) => AnimatedBuilder(animation: store, builder: (context, _) {
    Reading? found;
    for (final reading in store.history) { if (reading.id == readingId) { found = reading; break; } }
    final reading = found;
    if (reading == null) return Scaffold(appBar: AppBar(), body: const Center(child: Text('Reading not found')));
    return Scaffold(appBar: AppBar(title: Text(reading.title), actions: [IconButton(onPressed: () => store.toggleFavorite(reading.id), icon: Icon(reading.isFavorite ? Icons.favorite : Icons.favorite_border)), IconButton(onPressed: () { Clipboard.setData(ClipboardData(text: reading.body)); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr(store, 'copied')))); }, icon: const Icon(Icons.copy))]), body: ListView(padding: const EdgeInsets.all(18), children: [Text(reading.createdAt, style: const TextStyle(color: Colors.black54)), const SizedBox(height: 18), SelectableText(reading.body, style: const TextStyle(height: 1.7, fontSize: 16))]));
  });
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key, required this.store});
  final AppStore store;
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final name = TextEditingController();
  final place = TextEditingController();
  DateTime? date;
  TimeOfDay? time;
  String gender = '';
  bool initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!initialized) {
      name.text = widget.store.name; place.text = widget.store.birthplace; gender = widget.store.gender;
      date = DateTime.tryParse(widget.store.birthDate);
      final parts = widget.store.birthTime.split(':');
      if (parts.length == 2) time = TimeOfDay(hour: int.tryParse(parts[0]) ?? 0, minute: int.tryParse(parts[1]) ?? 0);
      initialized = true;
    }
  }

  @override
  void dispose() { name.dispose(); place.dispose(); super.dispose(); }
  Future<void> chooseDate() async { final d = await showDatePicker(context: context, initialDate: date ?? DateTime(2000), firstDate: DateTime(1900), lastDate: DateTime.now()); if (d != null) setState(() => date = d); }
  Future<void> chooseTime() async { final t = await showTimePicker(context: context, initialTime: time ?? TimeOfDay.now()); if (t != null) setState(() => time = t); }

  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: Text(tr(widget.store, 'profileTitle'))), body: ListView(padding: const EdgeInsets.all(18), children: [
    TextField(controller: name, decoration: InputDecoration(labelText: tr(widget.store, 'name'))), const SizedBox(height: 12),
    OutlinedButton.icon(onPressed: chooseDate, icon: const Icon(Icons.calendar_month), label: Text('${tr(widget.store, 'birth')}: ${date == null ? tr(widget.store, 'unknown') : DateFormat.yMMMd().format(date!)}')),
    const SizedBox(height: 8), OutlinedButton.icon(onPressed: chooseTime, icon: const Icon(Icons.access_time), label: Text('${tr(widget.store, 'time')}: ${time?.format(context) ?? tr(widget.store, 'unknown')}')),
    const SizedBox(height: 12), TextField(controller: place, decoration: InputDecoration(labelText: tr(widget.store, 'place'))), const SizedBox(height: 12),
    DropdownButtonFormField<String>(initialValue: gender.isEmpty ? null : gender, decoration: InputDecoration(labelText: tr(widget.store, 'gender')), items: [DropdownMenuItem(value: 'male', child: Text(tr(widget.store, 'male'))), DropdownMenuItem(value: 'female', child: Text(tr(widget.store, 'female'))), DropdownMenuItem(value: 'other', child: Text(tr(widget.store, 'other')))], onChanged: (v) => setState(() => gender = v ?? '')),
    const SizedBox(height: 18), FilledButton(onPressed: () async { await widget.store.saveProfile(name: name.text, date: date == null ? '' : DateFormat('yyyy-MM-dd').format(date!), time: time == null ? '' : '${time!.hour.toString().padLeft(2, '0')}:${time!.minute.toString().padLeft(2, '0')}', place: place.text, gender: gender); if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr(widget.store, 'profileSaved')))); }, child: Text(tr(widget.store, 'save'))),
    const SizedBox(height: 24), Text(tr(widget.store, 'language'), style: const TextStyle(fontWeight: FontWeight.bold)), const SizedBox(height: 8),
    SegmentedButton<String>(segments: const [ButtonSegment(value: 'km', label: Text('ខ្មែរ')), ButtonSegment(value: 'en', label: Text('English')), ButtonSegment(value: 'zh', label: Text('中文'))], selected: {widget.store.language}, onSelectionChanged: (v) => widget.store.setLanguage(v.first)),
    const SizedBox(height: 24), Text(tr(widget.store, 'settings'), style: const TextStyle(fontWeight: FontWeight.bold)),
    Card(child: ListTile(leading: const Icon(Icons.workspace_premium, color: gold), title: Text(tr(widget.store, 'premium')), subtitle: Text(tr(widget.store, 'premiumText')), trailing: const Icon(Icons.chevron_right), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => PremiumPage(store: widget.store))))),
    Card(child: ListTile(leading: const Icon(Icons.download_outlined), title: Text(tr(widget.store, 'export')), subtitle: const Text('JSON backup · profile and saved readings'), onTap: () { Clipboard.setData(ClipboardData(text: widget.store.exportJson())); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr(widget.store, 'copied')))); })),
    Card(child: ListTile(leading: const Icon(Icons.delete_forever_outlined, color: Colors.red), title: Text(tr(widget.store, 'reset')), onTap: _confirmReset)),
    const SizedBox(height: 12), Text(tr(widget.store, 'disclaimer'), style: const TextStyle(color: Colors.black54, fontSize: 12)),
    const SizedBox(height: 10), const Text('MYSTIC KHMER · Offline Edition 1.1.0', textAlign: TextAlign.center, style: TextStyle(color: Colors.black45, fontSize: 11)),
  ]));

  Future<void> _confirmReset() async {
    final yes = await showDialog<bool>(context: context, builder: (ctx) => AlertDialog(title: Text(tr(widget.store, 'reset')), content: Text(widget.store.language == 'km' ? 'សកម្មភាពនេះនឹងលុប Profile និងប្រវត្តិអានទាំងអស់ពីឧបករណ៍នេះ។' : 'This removes the local profile and all saved readings from this device.'), actions: [TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr(widget.store, 'cancel'))), FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr(widget.store, 'confirm')))]));
    if (yes == true) { await widget.store.resetLocalData(); if (mounted) { setState(() { name.clear(); place.clear(); date = null; time = null; gender = ''; }); } }
  }
}

class PremiumPage extends StatelessWidget {
  const PremiumPage({super.key, required this.store});
  final AppStore store;
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: Text(tr(store, 'premium'))), body: ListView(padding: const EdgeInsets.all(20), children: [
    const Icon(Icons.workspace_premium, color: gold, size: 72), const SizedBox(height: 18), Text(tr(store, 'premiumText'), textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, height: 1.6)), const SizedBox(height: 22),
    const _PremiumFeature(icon: Icons.auto_awesome, title: 'Extended readings'), const _PremiumFeature(icon: Icons.cloud_sync, title: 'Cloud backup and sync'), const _PremiumFeature(icon: Icons.record_voice_over, title: 'Audio readings'), const _PremiumFeature(icon: Icons.smart_toy, title: 'AI-assisted explanations'),
    const SizedBox(height: 20), Text(tr(store, 'noPurchase'), textAlign: TextAlign.center, style: const TextStyle(color: Colors.black54)),
  ]));
}

class _PremiumFeature extends StatelessWidget {
  const _PremiumFeature({required this.icon, required this.title});
  final IconData icon;
  final String title;
  @override
  Widget build(BuildContext context) => Card(child: ListTile(leading: Icon(icon, color: gold), title: Text(title), trailing: const Icon(Icons.lock_outline, size: 18)));
}
