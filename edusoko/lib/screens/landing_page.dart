import 'dart:async';
import 'package:flutter/material.dart';

class LeftPage extends StatelessWidget {
  const LeftPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Left Page')),
      body: const Center(
        child: Text(
          'Welcome to the Left Destination!',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}

class RightPage extends StatelessWidget {
  const RightPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Right Page')),
      body: const Center(
        child: Text(
          'Welcome to the Right Destination!',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}

class Landing extends StatefulWidget {
  const Landing({super.key});

  @override
  State<Landing> createState() => _LandingState();
}

class _LandingState extends State<Landing> {
  // Combined image paths + messages
  final List<Map<String, String>> imageData = [
    {
      'path': 'lib/images/image1.webp',
      'message': 'Empowering learners through digital education.',
    },
    {
      'path': 'lib/images/image2.webp',
      'message': 'Connecting freelancers to global opportunities.',
    },
    {
      'path': 'lib/images/image3.webp',
      'message': 'Building brighter futures with technology.',
    },
  ];

  final List<Color> backgroundColors = [
    const Color(0xFFFFF5F5),
    const Color(0xFFF0F9F4),
    const Color(0xFFF5F7FF),
  ];

  late PageController _pageController;
  int _currentPage = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);

    _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (_pageController.hasClients) {
        int nextPage = (_currentPage + 1) % imageData.length;
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 700),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  Widget _buildDotIndicator(int index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: _currentPage == index ? 12.0 : 8.0,
      height: 8.0,
      margin: const EdgeInsets.symmetric(horizontal: 4.0),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: _currentPage == index
            ? Colors.deepPurple.shade900
            : Colors.grey.shade600,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color currentColor =
        backgroundColors[_currentPage % backgroundColors.length];

    final double screenHeight = MediaQuery.of(context).size.height;
    final double appBarHeight =
        MediaQuery.of(context).padding.top + kToolbarHeight;
    final double carouselHeight = screenHeight * 0.70;

    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
        color: currentColor,
        child: Column(
          children: <Widget>[
            // Top AppBar area
            Padding(
              padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
              child: AppBar(
                title: const Text('Edusoko'),
                automaticallyImplyLeading: false,
                backgroundColor: Colors.transparent,
                elevation: 0,
                foregroundColor: Colors.deepPurple.shade900,
              ),
            ),

            // --- Image Carousel ---
            SizedBox(
              height: carouselHeight - appBarHeight + kToolbarHeight,
              child: PageView.builder(
                controller: _pageController,
                itemCount: imageData.length,
                onPageChanged: (int index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (BuildContext context, int index) {
                  final image = imageData[index]['path']!;
                  final message = imageData[index]['message']!;

                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24.0,
                      vertical: 20.0,
                    ),
                    child: Column(
                      children: [
                        // Image Card
                        Expanded(
                          child: Card(
                            elevation: 12,
                            shadowColor: Colors.black26,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24.0),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(24.0),
                              child: Image.asset(
                                image,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    color: Colors.red.shade100,
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Failed to load image',
                                      style: TextStyle(color: Colors.red),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        // Fading Text Caption
                        AnimatedOpacity(
                          opacity: _currentPage == index ? 1.0 : 0.0,
                          duration: const Duration(milliseconds: 800),
                          curve: Curves.easeInOut,
                          child: Text(
                            message,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.deepPurple.shade900,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            const Spacer(flex: 1),

            // Dot Indicators
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                imageData.length,
                (index) => _buildDotIndicator(index),
              ),
            ),

            const Spacer(flex: 2),

            // --- Bottom Buttons ---
            Padding(
              padding: const EdgeInsets.only(
                left: 20.0,
                right: 20.0,
                bottom: 30.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LeftPage(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Find Freelancers'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 97, 145, 222),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 15,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 5,
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const RightPage(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('Find Dream Job'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 15,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
