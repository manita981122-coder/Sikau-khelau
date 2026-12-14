import 'package:flutter/material.dart';

void main() => runApp(const SikauKhelauApp());

class SikauKhelauApp extends StatelessWidget {
  const SikauKhelauApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sikau Khelau',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF7654C8)),
        scaffoldBackgroundColor: const Color(0xFFFFF8E8),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(fontWeight: FontWeight.w900),
          titleLarge: TextStyle(fontWeight: FontWeight.w800),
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
    final games = [
      _Game('ABC अक्षर', 'Learn Alphabet', '🔤', const Color(0xFFDDF3FF),
          () => _open(context, const AlphabetGame())),
      _Game('गन्ती सिकौँ', 'Learn Numbers', '🔢', const Color(0xFFE5F7D9),
          () => _open(context, const CountingGame())),
      _Game('जनावर चिनौँ', 'Learn Animals', '🐘', const Color(0xFFFFE5EC),
          () => _open(context, const AnimalGame())),
      _Game('रंग चिनौँ', 'Learn Colors', '🎨', const Color(0xFFECE5FF),
          () => _open(context, const ColorGame())),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('🌈 Sikau Khelau',
            style: TextStyle(fontWeight: FontWeight.w900, color: Color(0xFF6746B5))),
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFFE5A8), Color(0xFFFFF1D4)],
                ),
                borderRadius: BorderRadius.circular(28),
              ),
              child: const Column(
                children: [
                  Text('नमस्ते बच्चाहरू! 👋', textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 27, fontWeight: FontWeight.w900)),
                  SizedBox(height: 8),
                  Text("Let's Learn & Play!", style: TextStyle(fontSize: 18)),
                  SizedBox(height: 8),
                  Text('खेल्दै सिकौँ, रमाउँदै बढौँ ⭐',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const Text('आफ्नो खेल छान्नुहोस्', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900)),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: games.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12,
                childAspectRatio: 1.05,
              ),
              itemBuilder: (context, i) {
                final g = games[i];
                return InkWell(
                  borderRadius: BorderRadius.circular(24),
                  onTap: g.open,
                  child: Container(
                    decoration: BoxDecoration(color: g.color, borderRadius: BorderRadius.circular(24)),
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(g.emoji, style: const TextStyle(fontSize: 48)),
                        const SizedBox(height: 8),
                        Text(g.nepali, textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                        Text(g.english, textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 18),
            const Text('अभिभावकका लागि: यो प्रारम्भिक संस्करणमा विज्ञापन, लगइन वा अनलाइन च्याट छैन।',
                textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: Colors.black54)),
          ],
        ),
      ),
    );
  }

  void _open(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }
}

class _Game {
  final String nepali, english, emoji;
  final Color color;
  final VoidCallback open;
  _Game(this.nepali, this.english, this.emoji, this.color, this.open);
}

class CountingGame extends StatefulWidget {
  const CountingGame({super.key});
  @override
  State<CountingGame> createState() => _CountingGameState();
}

class _CountingGameState extends State<CountingGame> {
  final questions = const [
    ('🍎', 3), ('⭐', 2), ('🐥', 4), ('🍌', 5), ('🎈', 1),
  ];
  int index = 0, score = 0;
  int? chosen;
  @override
  Widget build(BuildContext context) {
    final q = questions[index];
    return _GameScaffold(
      title: 'गन्ती सिकौँ | Count',
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Text('प्रश्न ${index + 1} / ${questions.length}',
            style: const TextStyle(fontSize: 16, color: Colors.black54)),
        const SizedBox(height: 18),
        const Text('कति वटा छन्? How many?', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900)),
        const SizedBox(height: 28),
        Text(List.filled(q.$2, q.$1).join('  '), style: const TextStyle(fontSize: 43)),
        const SizedBox(height: 28),
        Wrap(spacing: 14, children: [1, 2, 3, 4, 5].map((n) =>
          ElevatedButton(
            onPressed: chosen == null ? () => setState(() {
              chosen = n;
              if (n == q.$2) score++;
            }) : null,
            child: Padding(padding: const EdgeInsets.all(8), child: Text('$n', style: const TextStyle(fontSize: 25))),
          )).toList()),
        if (chosen != null) ...[
          const SizedBox(height: 20),
          Text(chosen == q.$2 ? '🎉 शाबास! Very Good!' : 'फेरि प्रयास गरौँ! सही उत्तर ${q.$2}',
              textAlign: TextAlign.center, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text('⭐ अंक: $score', style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () => setState(() {
              index = (index + 1) % questions.length;
              chosen = null;
            }),
            child: Text(index == questions.length - 1 ? 'फेरि खेलौँ | Play Again' : 'अर्को | Next'),
          ),
        ],
      ]),
    );
  }
}

class AlphabetGame extends StatelessWidget {
  const AlphabetGame({super.key});
  @override
  Widget build(BuildContext context) => _GameScaffold(
    title: 'ABC अक्षर',
    child: Wrap(alignment: WrapAlignment.center, spacing: 12, runSpacing: 12,
      children: ['A – Apple 🍎', 'B – Ball ⚽', 'C – Cat 🐱', 'D – Dog 🐶',
        'E – Elephant 🐘', 'F – Fish 🐟'].map((s) => Chip(
          label: Text(s, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          padding: const EdgeInsets.all(12),
        )).toList()),
  );
}

class AnimalGame extends StatefulWidget {
  const AnimalGame({super.key});
  @override
  State<AnimalGame> createState() => _AnimalGameState();
}
class _AnimalGameState extends State<AnimalGame> {
  final animals = const [('🐘', 'हात्ती', 'Elephant'), ('🐱', 'बिरालो', 'Cat'),
    ('🐶', 'कुकुर', 'Dog'), ('🦁', 'सिंह', 'Lion')];
  int i = 0;
  @override
  Widget build(BuildContext context) {
    final a = animals[i];
    return _GameScaffold(title: 'जनावर चिनौँ | Animals', child: Column(
      mainAxisAlignment: MainAxisAlignment.center, children: [
        Text(a.$1, style: const TextStyle(fontSize: 100)),
        Text(a.$2, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w900)),
        Text(a.$3, style: const TextStyle(fontSize: 22)),
        const SizedBox(height: 24),
        FilledButton(onPressed: () => setState(() => i = (i + 1) % animals.length),
          child: const Text('अर्को जनावर | Next')),
      ],
    ));
  }
}

class ColorGame extends StatefulWidget {
  const ColorGame({super.key});
  @override
  State<ColorGame> createState() => _ColorGameState();
}
class _ColorGameState extends State<ColorGame> {
  final colors = const [('रातो', 'Red', Colors.red), ('निलो', 'Blue', Colors.blue),
    ('हरियो', 'Green', Colors.green), ('पहेंलो', 'Yellow', Colors.amber)];
  int i = 0;
  @override
  Widget build(BuildContext context) {
    final c = colors[i];
    return _GameScaffold(title: 'रंग चिनौँ | Colors', child: Column(
      mainAxisAlignment: MainAxisAlignment.center, children: [
        Container(width: 170, height: 170, decoration: BoxDecoration(
          color: c.$3, borderRadius: BorderRadius.circular(35))),
        const SizedBox(height: 20),
        Text('${c.$1} | ${c.$2}', style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w900)),
        const SizedBox(height: 20),
        FilledButton(onPressed: () => setState(() => i = (i + 1) % colors.length),
          child: const Text('अर्को रंग | Next Color')),
      ],
    ));
  }
}

class _GameScaffold extends StatelessWidget {
  final String title;
  final Widget child;
  const _GameScaffold({required this.title, required this.child});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title), backgroundColor: Colors.transparent),
    body: SafeArea(child: Center(child: Padding(padding: const EdgeInsets.all(20), child: child))),
  );
}
