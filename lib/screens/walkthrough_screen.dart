import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../providers/app_state_provider.dart';

class WalkthroughScreen extends StatefulWidget {
  const WalkthroughScreen({Key? key}) : super(key: key);

  @override
  State<WalkthroughScreen> createState() => _WalkthroughScreenState();
}

class _WalkthroughScreenState extends State<WalkthroughScreen> {
  late PageController _pageController;
  int _currentPage = 0;

  final List<WalkthroughPage> _pages = [
    WalkthroughPage(
      title: 'Welcome to Kiosk Mode',
      description: 'Transform your device into a dedicated kiosk experience. '
          'Your chosen website will be displayed fullscreen.',
      icon: Icons.fullscreen,
      color: const Color(0xFFDC143C), // SmartMenu Red
    ),
    WalkthroughPage(
      title: 'Enter Your Website Link',
      description:
          'You\'ve entered your kiosk URL. This is the website that will be '
          'displayed when kiosk mode is active.',
      icon: Icons.link,
      color: const Color(0xFFFFC107), // SmartMenu Yellow
    ),
    WalkthroughPage(
      title: 'Activate Kiosk Mode',
      description: 'Press "Turn On Kiosk Mode" to start the kiosk experience. '
          'The app will go fullscreen and block system navigation.',
      icon: Icons.lock,
      color: const Color(0xFFDC143C), // SmartMenu Red
    ),
    WalkthroughPage(
      title: 'Using Your Kiosk',
      description: 'While in kiosk mode, users can interact with your website. '
          'Press the close button in the app bar to exit kiosk mode.',
      icon: Icons.touch_app,
      color: const Color(0xFFFFC107), // SmartMenu Yellow
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _completeWalkthrough() async {
    final appState = Provider.of<AppStateProvider>(context, listen: false);
    await appState.completeWalkthrough();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() => _currentPage = index);
              },
              itemCount: _pages.length,
              itemBuilder: (context, index) {
                final page = _pages[index];
                return _buildPage(page);
              },
            ),
          ),
          // Bottom navigation
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                SmoothPageIndicator(
                  controller: _pageController,
                  count: _pages.length,
                  effect: const ExpandingDotsEffect(
                    activeDotColor: Color(0xFFDC143C),
                    dotColor: Colors.grey,
                    dotHeight: 8,
                    dotWidth: 8,
                  ),
                ),
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (_currentPage > 0)
                      TextButton.icon(
                        onPressed: () {
                          _pageController.previousPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                        icon: const Icon(Icons.arrow_back),
                        label: const Text('Back'),
                      )
                    else
                      const SizedBox(width: 100),
                    if (_currentPage < _pages.length - 1)
                      TextButton(
                        onPressed: () {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                        child: const Text('Skip'),
                      )
                    else
                      const SizedBox(width: 60),
                    if (_currentPage == _pages.length - 1)
                      ElevatedButton.icon(
                        onPressed: _completeWalkthrough,
                        icon: const Icon(Icons.check),
                        label: const Text('Done'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFDC143C),
                          foregroundColor: Colors.white,
                        ),
                      )
                    else
                      ElevatedButton.icon(
                        onPressed: () {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                        icon: const Icon(Icons.arrow_forward),
                        label: const Text('Next'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFDC143C),
                          foregroundColor: Colors.white,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPage(WalkthroughPage page) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 60),
            Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                color: page.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Icon(
                page.icon,
                size: 80,
                color: page.color,
              ),
            ),
            const SizedBox(height: 48),
            Text(
              page.title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Text(
              page.description,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.grey[600],
                    height: 1.6,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }
}

class WalkthroughPage {
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  WalkthroughPage({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}
