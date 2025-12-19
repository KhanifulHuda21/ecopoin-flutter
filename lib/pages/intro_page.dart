import 'package:flutter/material.dart';
import 'onboarding_page.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  final PageController _controller = PageController();
  int currentIndex = 0;

  final List<_IntroModel> pages = [
    _IntroModel(
      image: 'assets/images/intro1.png',
      title: 'Menabung Dengan Sampah',
      desc:
          'Mengumpulkan sampah tanpa terasa saldo bertambah.',
    ),
    _IntroModel(
      image: 'assets/images/intro2.png',
      title: 'Isi ulang kebutuhan\nrumah tangga',
      desc:
          'Mengumpulkan sampah, bisa mengisi ulang sabun yang habis dirumah',
    ),
    _IntroModel(
      image: 'assets/images/intro3.png',
      title: 'Lingkungan bersih',
      desc:
          'Lingkungan sekitar menjadi bersih dan sehat',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFDFF5DC),
      body: SafeArea(
        child: Column(
          children: [
            /// BACK BUTTON
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),

            /// LOGO
            Image.asset(
              'assets/images/ecopoin1.png',
              height: 180,
            ),

            const SizedBox(height: 24),

            /// PAGE VIEW
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: pages.length,
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  final item = pages[index];
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        item.image,
                        height: 200,
                      ),
                      const SizedBox(height: 32),
                      Text(
                        item.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Padding(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 32),
                        child: Text(
                          item.desc,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.black54,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            /// INDICATOR
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                pages.length,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: currentIndex == index ? 10 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: currentIndex == index
                        ? Colors.green
                        : Colors.green.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            /// BUTTON
            if (currentIndex == pages.length - 1)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: SizedBox(
                  width: double.infinity,
                  height: 45,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const OnboardingPage(),
                        ),
                      );
                    },
                    child: const Text('Masuk'),
                  ),
                ),
              ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

/// MODEL
class _IntroModel {
  final String image;
  final String title;
  final String desc;

  _IntroModel({
    required this.image,
    required this.title,
    required this.desc,
  });
}
