
import 'package:flutter/material.dart';

void main() {
  runApp(const SikauKhelauApp());
}

class SikauKhelauApp extends StatelessWidget {
  const SikauKhelauApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sikau Khelau',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5FAFF),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7654C8),
        ),
        fontFamily: 'Roboto',
      ),
      home: const HomePage(),
    );
  }
}

// LEARNING DATA

class LearnItem {
  final String title;
  final String subtitle;
  final String emoji;

  const LearnItem(this.title, this.subtitle, this.emoji);
}

final alphabet = List<LearnItem>.generate(
  26,
  (i) => LearnItem(
    String.fromCharCode(65 + i),
    'Letter ${String.fromCharCode(65 + i)}',
    const [
      '🍎', '⚽', '🐱', '🐶', '🐘', '🐟',
      '🍇', '🏠', '🍦', '🧃', '🪁', '🦁',
      '🌙', '🥜', '🍊', '🐼', '👸', '🐰',
      '☀️', '🐯', '☂️', '🚐', '⌚', '❌',
      '🪀', '🦓'
    ][i],
  ),
);

final nepaliLetters = [
  'अ', 'आ', 'इ', 'ई', 'उ', 'ऊ', 'ऋ',
  'ए', 'ऐ', 'ओ', 'औ', 'अं', 'अः',
  'क', 'ख', 'ग', 'घ', 'ङ',
  'च', 'छ', 'ज', 'झ', 'ञ',
  'ट', 'ठ', 'ड', 'ढ', 'ण',
  'त', 'थ', 'द', 'ध', 'न',
  'प', 'फ', 'ब', 'भ', 'म',
  'य', 'र', 'ल', 'व', 'श', 'ष', 'स', 'ह'
].map((letter) => LearnItem(letter, 'नेपाली अक्षर', '📖')).toList();

final numbers = List<LearnItem>.generate(
  100,
  (i) => LearnItem('${i + 1}', 'Number ${i + 1}', '🔢'),
);

final animals = const [
  LearnItem('हात्ती', 'Elephant', '🐘'),
  LearnItem('बिरालो', 'Cat', '🐱'),
  LearnItem('कुकुर', 'Dog', '🐶'),
  LearnItem('सिंह', 'Lion', '🦁'),
  LearnItem('बाघ', 'Tiger', '🐯'),
  LearnItem('बाँदर', 'Monkey', '🐒'),
  LearnItem('गाई', 'Cow', '🐄'),
  LearnItem('घोडा', 'Horse', '🐎'),
  LearnItem('खरायो', 'Rabbit', '🐰'),
  LearnItem('जिराफ', 'Giraffe', '🦒'),
  LearnItem('भालु', 'Bear', '🐻'),
  LearnItem('पाण्डा', 'Panda', '🐼'),
];

final birds = const [
  LearnItem('मयूर', 'Peacock', '🦚'),
  LearnItem('सुगा', 'Parrot', '🦜'),
  LearnItem('काग', 'Crow', '🐦‍⬛'),
  LearnItem('कुखुरा', 'Hen', '🐔'),
  LearnItem('हाँस', 'Duck', '🦆'),
  LearnItem('चील', 'Eagle', '🦅'),
];

final colors = const [
  LearnItem('रातो', 'Red', '🔴'),
  LearnItem('निलो', 'Blue', '🔵'),
  LearnItem('हरियो', 'Green', '🟢'),
  LearnItem('पहेंलो', 'Yellow', '🟡'),
  LearnItem('कालो', 'Black', '⚫'),
  LearnItem('सेतो', 'White', '⚪'),
  LearnItem('गुलाबी', 'Pink', '🌸'),
  LearnItem('बैजनी', 'Purple', '🟣'),
  LearnItem('सुन्तला', 'Orange', '🟠'),
];

final fruits = const [
  LearnItem('स्याउ', 'Apple', '🍎'),
  LearnItem('केरा', 'Banana', '🍌'),
  LearnItem('आँप', 'Mango', '🥭'),
  LearnItem('सुन्तला', 'Orange', '🍊'),
  LearnItem('अंगुर', 'Grapes', '🍇'),
  LearnItem('तरबुजा', 'Watermelon', '🍉'),
  LearnItem('भुइँकटहर', 'Pineapple', '🍍'),
  LearnItem('मेवा', 'Papaya', '🍈'),
];

final vegetables = const [
  LearnItem('आलु', 'Potato', '🥔'),
  LearnItem('गाजर', 'Carrot', '🥕'),
  LearnItem('टमाटर', 'Tomato', '🍅'),
  LearnItem('प्याज', 'Onion', '🧅'),
  LearnItem('मकै', 'Corn', '🌽'),
  LearnItem('बन्दा', 'Cabbage', '🥬'),
];

final shapes = const [
  LearnItem('गोलो', 'Circle', '🔵'),
  LearnItem('वर्ग', 'Square', '🟦'),
  LearnItem('त्रिभुज', 'Triangle', '🔺'),
  LearnItem('तारा', 'Star', '⭐'),
  LearnItem('मुटु', 'Heart', '❤️'),
  LearnItem('आयत', 'Rectangle', '🟪'),
];

// HOME PAGE

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int stars = 0;

  void addStars() {
    setState(() => stars++);
  }

  void openLesson(String title, List<LearnItem> items) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LessonPage(
          title: title,
          items: items,
          onLearn: addStars,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sections = [
      _Section('ABC अक्षर', 'English Alphabet', '🔤',
          const Color(0xFFDDF3FF), () => openLesson('ABC अक्षर', alphabet)),
      _Section('नेपाली वर्णमाला', 'Nepali Alphabet', '🇳🇵',
          const Color(0xFFFFE6D8), () => openLesson('नेपाली वर्णमाला', nepaliLetters)),
      _Section('गन्ती सिकौँ', 'Numbers 1–100', '🔢',
          const Color(0xFFE5F7D9), () => openLesson('गन्ती सिकौँ', numbers)),
      _Section('जनावर चिनौँ', 'Animals', '🐘',
          const Color(0xFFFFE5EC), () => openLesson('जनावर चिनौँ', animals)),
      _Section('चरा चिनौँ', 'Birds', '🦜',
          const Color(0xFFDDF8F4), () => openLesson('चरा चिनौँ', birds)),
      _Section('रंग चिनौँ', 'Colors', '🎨',
          const Color(0xFFECE5FF), () => openLesson('रंग चिनौँ', colors)),
      _Section('फलफूल चिनौँ', 'Fruits', '🍎',
          const Color(0xFFFFF0C9), () => openLesson('फलफूल चिनौँ', fruits)),
      _Section('तरकारी चिनौँ', 'Vegetables', '🥕',
          const Color(0xFFE5F5D9), () => openLesson('तरकारी चिनौँ', vegetables)),
      _Section('आकार चिनौँ', 'Shapes', '🔺',
          const Color(0xFFE7E7FF), () => openLesson('आकार चिनौँ', shapes)),
      _Section('रमाइला खेल', 'Fun Quiz Games', '🎮',
          const Color(0xFFFFDDF0), () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => QuizPage(onReward: addStars),
              ),
            );
          }),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text(
          '🌈 Sikau Khelau',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            color: Color(0xFF6746B5),
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Center(
              child: Text(
                '⭐ $stars',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFB9E8FF), Color(0xFFE5D8FF)],
                ),
                borderRadius: BorderRadius.circular(28),
              ),
              child: const Column(
                children: [
                  Text('नमस्ते बच्चाहरू! 👋',
                      style: TextStyle(
                          fontSize: 27, fontWeight: FontWeight.w900)),
                  SizedBox(height: 10),
                  Text("Let's Learn & Play!",
                      style: TextStyle(fontSize: 19)),
                  SizedBox(height: 8),
                  Text('खेल्दै सिकौँ, रमाउँदै बढौँ ⭐',
                      style: TextStyle(
                          fontSize: 17, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'आफ्नो मनपर्ने पाठ छान्नुहोस्',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 14),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: sections.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 13,
                crossAxisSpacing: 13,
                childAspectRatio: 1.05,
              ),
              itemBuilder: (context, i) {
                final s = sections[i];
                return InkWell(
                  borderRadius: BorderRadius.circular(25),
                  onTap: s.open,
                  child: Ink(
                    decoration: BoxDecoration(
                      color: s.color,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: s.color.withValues(alpha: 0.7),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(s.emoji,
                            style: const TextStyle(fontSize: 45)),
                        const SizedBox(height: 9),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          child: Text(
                            s.title,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(s.subtitle,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFFFEDC2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '🏆 तपाईंले अहिलेसम्म $stars वटा स्टार कमाउनुभएको छ!',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              'अभिभावकका लागि: यो संस्करणमा लगइन वा अनलाइन च्याट छैन।',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

class _Section {
  final String title, subtitle, emoji;
  final Color color;
  final VoidCallback open;

  const _Section(
      this.title, this.subtitle, this.emoji, this.color, this.open);
}

// LEARNING PAGE

class LessonPage extends StatefulWidget {
  final String title;
  final List<LearnItem> items;
  final VoidCallback onLearn;

  const LessonPage({
    super.key,
    required this.title,
    required this.items,
    required this.onLearn,
  });

  @override
  State<LessonPage> createState() => _LessonPageState();
}

class _LessonPageState extends State<LessonPage> {
  int index = 0;
  final Set<int> learned = {};

  @override
  Widget build(BuildContext context) {
    final item = widget.items[index];

    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              LinearProgressIndicator(
                value: (index + 1) / widget.items.length,
                minHeight: 9,
                borderRadius: BorderRadius.circular(20),
                color: Colors.deepPurple,
              ),
              const SizedBox(height: 15),
              Text(
                '${index + 1} / ${widget.items.length}',
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const Spacer(),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: const Color(0xFFECE5FF),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  children: [
                    Text(item.emoji,
                        style: const TextStyle(fontSize: 85)),
                    const SizedBox(height: 20),
                    Text(
                      item.title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      item.subtitle,
                      style: const TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: learned.contains(index)
                      ? null
                      : () {
                          setState(() => learned.add(index));
                          widget.onLearn();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('⭐ शाबास! एक स्टार प्राप्त भयो!'),
                            ),
                          );
                        },
                  icon: const Icon(Icons.star),
                  label: Text(
                    learned.contains(index)
                        ? 'सिकिसक्नुभयो!'
                        : 'मैले सिकेँ! Earn Star',
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: index == 0
                          ? null
                          : () => setState(() => index--),
                      child: const Text('अघिल्लो'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: index == widget.items.length - 1
                          ? () => Navigator.pop(context)
                          : () => setState(() => index++),
                      child: Text(
                        index == widget.items.length - 1
                            ? 'समाप्त'
                            : 'अर्को ➜',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// COUNTING QUIZ

class QuizQuestion {
  final String emoji;
  final int answer;

  const QuizQuestion(this.emoji, this.answer);
}

class QuizPage extends StatefulWidget {
  final VoidCallback onReward;

  const QuizPage({super.key, required this.onReward});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final questions = const [
    QuizQuestion('🍎', 3),
    QuizQuestion('⭐', 2),
    QuizQuestion('🐥', 4),
    QuizQuestion('🍌', 5),
    QuizQuestion('🎈', 1),
  ];

  int index = 0;
  int score = 0;
  int? selected;

  @override
  Widget build(BuildContext context) {
    final q = questions[index];

    return Scaffold(
      appBar: AppBar(title: const Text('🎮 रमाइलो Quiz')),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('प्रश्न ${index + 1} / ${questions.length}',
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 25),
            const Text(
              'कति वटा छन्?',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 25),
            Text(
              List.filled(q.answer, q.emoji).join('  '),
              style: const TextStyle(fontSize: 45),
            ),
            const SizedBox(height: 30),
            Wrap(
              spacing: 14,
              runSpacing: 12,
              alignment: WrapAlignment.center,
              children: [1, 2, 3, 4, 5].map((n) {
                return ElevatedButton(
                  onPressed: selected == null
                      ? () {
                          setState(() => selected = n);
                          if (n == q.answer) {
                            score++;
                            widget.onReward();
                          }
                        }
                      : null,
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Text('$n',
                        style: const TextStyle(fontSize: 25)),
                  ),
                );
              }).toList(),
            ),
            if (selected != null) ...[
              const SizedBox(height: 25),
              Text(
                selected == q.answer
                    ? '🎉 शाबास! सही उत्तर!'
                    : 'फेरि प्रयास गरौँ! सही उत्तर ${q.answer}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text('⭐ तपाईंको अंक: $score',
                  style: const TextStyle(fontSize: 18)),
              const SizedBox(height: 15),
              FilledButton(
                onPressed: () {
                  if (index == questions.length - 1) {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text('🎉 खेल समाप्त!'),
                        content: Text('तपाईंले $score / ${questions.length} अंक प्राप्त गर्नुभयो।'),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                              Navigator.pop(context);
                            },
                            child: const Text('Home'),
                          ),
                        ],
                      ),
                    );
                  } else {
                    setState(() {
                      index++;
                      selected = null;
                    });
                  }
                },
                child: Text(index == questions.length - 1
                    ? 'नतिजा हेर्नुहोस्'
                    : 'अर्को प्रश्न'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
