import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:smart_travel_app/screens/auth/login_screen.dart';

// ─────────────────────────────────────────────────────────────
//  DATA
// ─────────────────────────────────────────────────────────────

class _PageData {
  final String imagePath;
  final String label;
  final String title;
  final String subtitle;
  final String buttonText;

  const _PageData({
    required this.imagePath,
    required this.label,
    required this.title,
    required this.subtitle,
    required this.buttonText,
  });
}

const _pages = [
  _PageData(
    imagePath: 'assets/images/onboard1.jpg',
    label: 'EXPLORE',
    title: 'Discover\ncities, Hotels\n& history',
    subtitle: 'Tailored for you',
    buttonText: 'Get Started',
  ),
  _PageData(
    imagePath: 'assets/images/onboard2.jpg',
    label: 'SMART TRAVEL',
    title: 'Recommendations\nbased on your\nbudget',
    subtitle: 'Powered by AI · Personalized daily',
    buttonText: 'Next',
  ),
  _PageData(
    imagePath: 'assets/images/onboard3.jpg',
    label: 'YOUR JOURNEY',
    title: "Let's make\nyour dream\nvacation.",
    subtitle: 'Start planning in seconds',
    buttonText: 'Sign Up Now',
  ),
];

// ─────────────────────────────────────────────────────────────
//  ONBOARDING SCREEN
// ─────────────────────────────────────────────────────────────

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  late List<AnimationController> _textControllers;

  @override
  void initState() {
    super.initState();
    _textControllers = List.generate(
      _pages.length,
      (_) => AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 600),
      ),
    );
    _textControllers[0].forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    for (final c in _textControllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() => _currentPage = index);
    _textControllers[index].forward(from: 0);
  }

  void _next() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
    } else {
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const LoginScreen(),
          transitionDuration: const Duration(milliseconds: 300),
          transitionsBuilder: (_, animation, __, child) => FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOut,
            ),
            child: child,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            // ── Full-screen paged images ──
            PageView.builder(
              controller: _pageController,
              onPageChanged: _onPageChanged,
              itemCount: _pages.length,
              itemBuilder: (context, index) {
                return SizedBox.expand(
                  child: Image.asset(
                    _pages[index].imagePath,
                    fit: BoxFit.cover,
                  ),
                );
              },
            ),

            // ── Gradient overlay ──
            Positioned.fill(
              child: IgnorePointer(
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: [0.0, 0.4, 0.72, 1.0],
                      colors: [
                        Color(0x55000000),
                        Colors.transparent,
                        Color(0xAA000000),
                        Color(0xF2000000),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // ── Bottom content ──
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(28, 0, 28, 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _AnimatedLabel(
                        controller: _textControllers[_currentPage],
                        text: _pages[_currentPage].label,
                      ),
                      const SizedBox(height: 10),
                      _AnimatedTitle(
                        controller: _textControllers[_currentPage],
                        text: _pages[_currentPage].title,
                      ),
                      const SizedBox(height: 10),
                      _AnimatedSubtitle(
                        controller: _textControllers[_currentPage],
                        text: _pages[_currentPage].subtitle,
                      ),
                      const SizedBox(height: 36),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          _DotsIndicator(
                            count: _pages.length,
                            current: _currentPage,
                          ),
                          const Spacer(),
                        ],
                      ),
                      const SizedBox(height: 20),
                      _CTAButton(
                        label: _pages[_currentPage].buttonText,
                        isLast: _currentPage == _pages.length - 1,
                        onTap: _next,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ── Skip (top right) ──
            if (_currentPage < _pages.length - 1)
              Positioned(
                top: 0,
                right: 0,
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 24, top: 8),
                    child: TextButton(
                      onPressed: () {
                        _pageController.animateToPage(
                          _pages.length - 1,
                          duration: const Duration(milliseconds: 400),
                          curve: Curves.easeInOutCubic,
                        );
                      },
                      child: Text(
                        'Skip',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.6),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  ANIMATED TEXT WIDGETS
// ─────────────────────────────────────────────────────────────

class _AnimatedLabel extends StatelessWidget {
  final AnimationController controller;
  final String text;
  const _AnimatedLabel({required this.controller, required this.text});

  @override
  Widget build(BuildContext context) {
    final fade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
          parent: controller,
          curve: const Interval(0.0, 0.5, curve: Curves.easeIn)),
    );
    final slide = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
        .animate(CurvedAnimation(
            parent: controller,
            curve: const Interval(0.0, 0.6, curve: Curves.easeOutCubic)));
    return AnimatedBuilder(
      animation: controller,
      builder: (_, __) => FadeTransition(
        opacity: fade,
        child: SlideTransition(
          position: slide,
          child: Row(
            children: [
              Container(
                width: 20,
                height: 2,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                text,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 3.0,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AnimatedTitle extends StatelessWidget {
  final AnimationController controller;
  final String text;
  const _AnimatedTitle({required this.controller, required this.text});

  @override
  Widget build(BuildContext context) {
    final fade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
          parent: controller,
          curve: const Interval(0.1, 0.6, curve: Curves.easeIn)),
    );
    final slide = Tween<Offset>(begin: const Offset(0, 0.25), end: Offset.zero)
        .animate(CurvedAnimation(
            parent: controller,
            curve: const Interval(0.1, 0.7, curve: Curves.easeOutCubic)));
    return AnimatedBuilder(
      animation: controller,
      builder: (_, __) => FadeTransition(
        opacity: fade,
        child: SlideTransition(
          position: slide,
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 40,
              fontWeight: FontWeight.w800,
              letterSpacing: -1.2,
              height: 1.1,
            ),
          ),
        ),
      ),
    );
  }
}

class _AnimatedSubtitle extends StatelessWidget {
  final AnimationController controller;
  final String text;
  const _AnimatedSubtitle({required this.controller, required this.text});

  @override
  Widget build(BuildContext context) {
    final fade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
          parent: controller,
          curve: const Interval(0.25, 0.75, curve: Curves.easeIn)),
    );
    final slide = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero)
        .animate(CurvedAnimation(
            parent: controller,
            curve: const Interval(0.25, 0.85, curve: Curves.easeOutCubic)));
    return AnimatedBuilder(
      animation: controller,
      builder: (_, __) => FadeTransition(
        opacity: fade,
        child: SlideTransition(
          position: slide,
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white.withOpacity(0.55),
              fontSize: 15,
              fontWeight: FontWeight.w400,
              letterSpacing: 0.2,
              height: 1.6,
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  DOTS
// ─────────────────────────────────────────────────────────────

class _DotsIndicator extends StatelessWidget {
  final int count;
  final int current;
  const _DotsIndicator({required this.count, required this.current});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(count, (i) {
        final isActive = i == current;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOutCubic,
          margin: const EdgeInsets.only(right: 6),
          width: isActive ? 24 : 7,
          height: 7,
          decoration: BoxDecoration(
            color: isActive ? Colors.white : Colors.white.withOpacity(0.3),
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  CTA BUTTON
// ─────────────────────────────────────────────────────────────

class _CTAButton extends StatefulWidget {
  final String label;
  final bool isLast;
  final VoidCallback onTap;
  const _CTAButton(
      {required this.label, required this.isLast, required this.onTap});

  @override
  State<_CTAButton> createState() => _CTAButtonState();
}

class _CTAButtonState extends State<_CTAButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _pressCtrl;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _pressCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 80));
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.97).animate(
        CurvedAnimation(parent: _pressCtrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _pressCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _pressCtrl.forward(),
      onTapUp: (_) {
        _pressCtrl.reverse();
        widget.onTap();
      },
      onTapCancel: () => _pressCtrl.reverse(),
      child: AnimatedBuilder(
        animation: _scaleAnim,
        builder: (_, child) =>
            Transform.scale(scale: _scaleAnim.value, child: child),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: double.infinity,
          height: 58,
          decoration: BoxDecoration(
            color: widget.isLast
                ? Colors.white
                : Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: widget.isLast
                  ? Colors.transparent
                  : Colors.white.withOpacity(0.4),
              width: 1.2,
            ),
            boxShadow: widget.isLast
                ? [
                    BoxShadow(
                      color: Colors.white.withOpacity(0.25),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : [],
          ),
          child: Center(
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: TextStyle(
                color: widget.isLast ? Colors.black : Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.4,
              ),
              child: Text(widget.label),
            ),
          ),
        ),
      ),
    );
  }
}