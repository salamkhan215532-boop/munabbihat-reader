import 'package:flutter/material.dart';
import 'package:pdfrx/pdfrx.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MunabbihatApp());
}

const gold = Color(0xFFD6AD55);
const lightGold = Color(0xFFFFE6A3);
const darkGold = Color(0xFF8B6828);
const background = Color(0xFF10131C);
const panel = Color(0xFF1B2030);
const crystal = Color(0xFF293449);
const white = Color(0xFFF7F2E8);
const muted = Color(0xFFB5B8C3);

class MunabbihatApp extends StatelessWidget {
  const MunabbihatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'منبہات',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: background,
        fontFamily: 'Arial',
        colorScheme: const ColorScheme.dark(
          primary: gold,
          secondary: lightGold,
          surface: panel,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: background,
          foregroundColor: lightGold,
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GoldenBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 25),

                const Icon(
                  Icons.auto_stories_rounded,
                  color: lightGold,
                  size: 75,
                ),

                const SizedBox(height: 15),

                const Text(
                  'منبہات',
                  style: TextStyle(
                    color: lightGold,
                    fontSize: 38,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'د علم او حکمت یوه ښکلې ډالۍ',
                  style: TextStyle(
                    color: muted,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 30),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF303B50),
                        Color(0xFF171D2B),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: gold.withOpacity(0.65),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: gold.withOpacity(0.12),
                        blurRadius: 25,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.menu_book_rounded,
                        size: 65,
                        color: gold,
                      ),

                      const SizedBox(height: 15),

                      const Text(
                        'مطالعه پیل کړئ',
                        style: TextStyle(
                          color: lightGold,
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        'د منبہات کتاب په یوه ښکلي چاپېریال کې ولولئ.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: muted,
                          height: 1.8,
                        ),
                      ),

                      const SizedBox(height: 22),

                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: gold,
                            foregroundColor: background,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const ReaderPage(),
                              ),
                            );
                          },
                          icon: const Icon(Icons.menu_book),
                          label: const Text(
                            'کتاب پرانیزئ',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                InfoCard(
                  icon: Icons.person,
                  title: 'لیکوال',
                  subtitle: 'علامه ابن حجر عسقلاني رحمه الله',
                ),

                const SizedBox(height: 12),

                InfoCard(
                  icon: Icons.design_services,
                  title: 'د اپلېکېشن ډیزاین',
                  subtitle: 'رحیم الله احمدي',
                ),

                const SizedBox(height: 25),

                MenuCard(
                  icon: Icons.info_outline,
                  title: 'پېژندنه او پیغام',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AboutPage(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 12),

                MenuCard(
                  icon: Icons.contact_support_outlined,
                  title: 'نظرونه او اړیکه',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ContactPage(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 30),

                const Text(
                  'الله تعالی دې دا هڅه قبوله کړي. آمین',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: lightGold,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 15),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ReaderPage extends StatefulWidget {
  const ReaderPage({super.key});

  @override
  State<ReaderPage> createState() => _ReaderPageState();
}

class _ReaderPageState extends State<ReaderPage> {
  late Future<int> savedPageFuture;
  final PdfViewerController controller = PdfViewerController();
  final ValueNotifier<int> currentPageNotifier = ValueNotifier<int>(1);

  @override
  void initState() {
    super.initState();
    savedPageFuture = loadPage();
  }

  @override
  void dispose() {
    currentPageNotifier.dispose();
    super.dispose();
  }

  Future<int> loadPage() async {
    final prefs = await SharedPreferences.getInstance();
    final page = prefs.getInt('munabbihat_last_page') ?? 1;
    currentPageNotifier.value = page;
    return page;
  }

  Future<void> savePage(int page) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('munabbihat_last_page', page);
  }

  Future<void> goToPageDialog() async {
    final textController = TextEditingController();

    final page = await showDialog<int>(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: panel,
          title: const Text(
            'د مخ شمېره ولیکئ',
            style: TextStyle(color: lightGold),
          ),
          content: TextField(
            controller: textController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              hintText: 'د بېلګې په توګه: 20',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('لغوه کول'),
            ),
            ElevatedButton(
              onPressed: () {
                final value = int.tryParse(textController.text.trim());
                if (value != null && value > 0) {
                  Navigator.pop(context, value);
                }
              },
              child: const Text('لاړ شئ'),
            ),
          ],
        );
      },
    );

    textController.dispose();

    if (page != null && mounted) {
      await controller.goToPage(pageNumber: page);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'منبہات',
          style: TextStyle(
            color: lightGold,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'د مخ شمېره',
            onPressed: goToPageDialog,
            icon: const Icon(
              Icons.find_in_page,
              color: gold,
            ),
          ),
        ],
      ),
      body: FutureBuilder<int>(
        future: savedPageFuture,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(color: gold),
            );
          }

          final initialPage = snapshot.data!;

          return Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: panel,
                  border: Border(
                    bottom: BorderSide(color: gold.withOpacity(0.3)),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'مطالعه روان ده',
                      style: TextStyle(color: muted),
                    ),
                    ValueListenableBuilder<int>(
                      valueListenable: currentPageNotifier,
                      builder: (context, page, _) {
                        return Text(
                          'مخ: $page',
                          style: const TextStyle(
                            color: gold,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: PdfViewer.asset(
                  'assets/munabbihat.pdf',
                  controller: controller,
                  initialPageNumber: initialPage,
                  params: PdfViewerParams(
                    backgroundColor: background,
                    // 1. میموری کیشے بڑھانا تاکہ صفحات فوراً کھلیں
                    maxImageBytesCachedOnMemory: 150 * 1024 * 1024,
                    // 2. رینڈرنگ کو ہلکا اور تیز رکھنا
                    getPageRenderingScale: (context, page, controller, estimatedScale) {
                      return estimatedScale * 0.85;
                    },
                    // 3. بغیر پوری اسکرین ریفریش کیے صرف صفحہ نمبر بدلنا
                    onPageChanged: (page) {
                      if (page != null && page != currentPageNotifier.value) {
                        currentPageNotifier.value = page;
                        savePage(page);
                      }
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('پېژندنه'),
      ),
      body: GoldenBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              const Icon(
                Icons.auto_stories,
                size: 65,
                color: lightGold,
              ),

              const SizedBox(height: 20),

              const Text(
                'منبہات',
                style: TextStyle(
                  fontSize: 32,
                  color: lightGold,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 25),

              InfoCard(
                icon: Icons.person,
                title: 'د کتاب لیکوال',
                subtitle: 'علامه ابن حجر عسقلاني رحمه الله',
              ),

              const SizedBox(height: 15),

              InfoCard(
                icon: Icons.design_services,
                title: 'د اپلېکېشن ډیزاین',
                subtitle: 'رحیم الله احمدي',
              ),

              const SizedBox(height: 25),

              const GlassCard(
                child: Column(
                  children: [
                    Text(
                      'یوه علمي ډالۍ',
                      style: TextStyle(
                        color: lightGold,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 15),

                    Text(
                      'دا اپلېکېشن د علم مینه‌والو، درنو استادانو او ګرانو والدینو ته د مینې او درناوي په ډالۍ کې وړاندې کېږي.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: white,
                        height: 2,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('نظرونه او اړیکه'),
      ),
      body: GoldenBackground(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: GlassCard(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(
                    Icons.favorite_outline,
                    size: 55,
                    color: lightGold,
                  ),

                  SizedBox(height: 20),

                  Text(
                    'ستاسو نظر زموږ لپاره ارزښت لري!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: lightGold,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 18),

                  Text(
                    'مهرباني وکړئ خپل نظرونه او وړاندیزونه له موږ سره شریک کړئ، او د نورو علمي او تخنیکي خدمتونو لپاره له موږ سره اړیکه ونیسئ.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: white,
                      fontSize: 16,
                      height: 2,
                    ),
                  ),

                  SizedBox(height: 25),

                  Divider(color: gold),

                  SizedBox(height: 15),

                  Text(
                    'رحیم الله احمدي',
                    style: TextStyle(
                      color: lightGold,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 12),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.phone,
                        color: gold,
                      ),
                      SizedBox(width: 10),
                      Text(
                        '0775256211',
                        style: TextStyle(
                          color: white,
                          fontSize: 18,
                        ),
                        textDirection: TextDirection.ltr,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const InfoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Row(
        children: [
          Icon(
            icon,
            size: 32,
            color: gold,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: lightGold,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: white,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MenuCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const MenuCard({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: gold, size: 30),
        title: Text(
          title,
          style: const TextStyle(
            color: lightGold,
            fontSize: 17,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: gold,
          size: 17,
        ),
      ),
    );
  }
}

class GlassCard extends StatelessWidget {
  final Widget child;

  const GlassCard({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: crystal.withOpacity(0.65),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: gold.withOpacity(0.35),
        ),
        boxShadow: [
          BoxShadow(
            color: gold.withOpacity(0.06),
            blurRadius: 18,
          ),
        ],
      ),
      child: child,
    );
  }
}

class GoldenBackground extends StatelessWidget {
  final Widget child;

  const GoldenBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF10131C),
            Color(0xFF202A3B),
            Color(0xFF10131C),
          ],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: gold.withOpacity(0.07),
              ),
            ),
          ),

          Positioned(
            bottom: -100,
            left: -100,
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: gold.withOpacity(0.06),
              ),
            ),
          ),

          child,
        ],
      ),
    );
  }
}
