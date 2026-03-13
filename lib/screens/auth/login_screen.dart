import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:smart_travel_app/screens/home/home_screen.dart';
import 'dart:ui';

// ─────────────────────────────────────────────────────────────
//  LOGIN SCREEN
// ─────────────────────────────────────────────────────────────

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _enterCtrl;
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscurePass = true;
  bool _rememberMe = true;

  @override
  void initState() {
    super.initState();
    _enterCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();
  }

  @override
  void dispose() {
    _enterCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Animation<double> _fade(double start, double end) =>
      Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _enterCtrl,
          curve: Interval(start, end, curve: Curves.easeOut),
        ),
      );

  Animation<Offset> _slide(double start, double end) =>
      Tween<Offset>(begin: const Offset(0, 0.12), end: Offset.zero).animate(
        CurvedAnimation(
          parent: _enterCtrl,
          curve: Interval(start, end, curve: Curves.easeOutCubic),
        ),
      );

  void _goToSignUp() {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => const SignUpScreen(),
        transitionDuration: const Duration(milliseconds: 280),
        transitionsBuilder: (_, anim, __, child) => SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1, 0),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
          child: child,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
            // 🖼️ CHANGE BACKGROUND IMAGE HERE
            Image.asset('assets/images/onboard2.jpg', fit: BoxFit.cover),

            // Scrim
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x33000000), Color(0x99000000)],
                ),
              ),
            ),

            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: AnimatedBuilder(
                    animation: _enterCtrl,
                    builder: (_, __) => Column(
                      children: [
                        const SizedBox(height: 40),

                        // ── Glass card ──
                        FadeTransition(
                          opacity: _fade(0.0, 0.7),
                          child: SlideTransition(
                            position: _slide(0.0, 0.7),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(28),
                              child: BackdropFilter(
                                filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                                child: Container(
                                  padding: const EdgeInsets.fromLTRB(28, 36, 28, 36),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.15),
                                    borderRadius: BorderRadius.circular(28),
                                    border: Border.all(
                                      color: Colors.white.withOpacity(0.35),
                                      width: 1.2,
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // Title
                                      FadeTransition(
                                        opacity: _fade(0.1, 0.6),
                                        child: SlideTransition(
                                          position: _slide(0.1, 0.6),
                                          child: const Text(
                                            'Login',
                                            style: TextStyle(
                                              fontSize: 38,
                                              fontWeight: FontWeight.w800,
                                              color: Colors.white,
                                              letterSpacing: -1.0,
                                              height: 1.1,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      FadeTransition(
                                        opacity: _fade(0.15, 0.65),
                                        child: Text(
                                          'Welcome back, please login to your account',
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Colors.white.withOpacity(0.7),
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),

                                      const SizedBox(height: 32),

                                      // Username
                                      FadeTransition(
                                        opacity: _fade(0.25, 0.75),
                                        child: SlideTransition(
                                          position: _slide(0.25, 0.75),
                                          child: _GlassField(
                                            controller: _emailCtrl,
                                            label: 'User Name',
                                            icon: Icons.person_outline_rounded,
                                            keyboardType: TextInputType.emailAddress,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 14),

                                      // Password
                                      FadeTransition(
                                        opacity: _fade(0.35, 0.82),
                                        child: SlideTransition(
                                          position: _slide(0.35, 0.82),
                                          child: _GlassField(
                                            controller: _passCtrl,
                                            label: 'Password',
                                            icon: Icons.lock_outline_rounded,
                                            obscure: _obscurePass,
                                            suffixIcon: GestureDetector(
                                              onTap: () => setState(
                                                  () => _obscurePass = !_obscurePass),
                                              child: Icon(
                                                _obscurePass
                                                    ? Icons.visibility_off_outlined
                                                    : Icons.visibility_outlined,
                                                color: Colors.white60,
                                                size: 20,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),

                                      const SizedBox(height: 16),

                                      // Remember me
                                      FadeTransition(
                                        opacity: _fade(0.4, 0.85),
                                        child: Row(
                                          children: [
                                            GestureDetector(
                                              onTap: () => setState(
                                                  () => _rememberMe = !_rememberMe),
                                              child: AnimatedContainer(
                                                duration: const Duration(milliseconds: 180),
                                                width: 22,
                                                height: 22,
                                                decoration: BoxDecoration(
                                                  color: _rememberMe
                                                      ? const Color(0xFF4CAF50)
                                                      : Colors.transparent,
                                                  borderRadius: BorderRadius.circular(6),
                                                  border: Border.all(
                                                    color: _rememberMe
                                                        ? const Color(0xFF4CAF50)
                                                        : Colors.white60,
                                                    width: 1.5,
                                                  ),
                                                ),
                                                child: _rememberMe
                                                    ? const Icon(Icons.check_rounded,
                                                        size: 14, color: Colors.white)
                                                    : null,
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            Text(
                                              'Remember me',
                                              style: TextStyle(
                                                color: Colors.white.withOpacity(0.8),
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            const Spacer(),
                                            GestureDetector(
                                              onTap: () {},
                                              child: Text(
                                                'Forgot password?',
                                                style: TextStyle(
                                                  color: Colors.white.withOpacity(0.6),
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      const SizedBox(height: 28),

                                      // Login button
                                      FadeTransition(
                                        opacity: _fade(0.5, 0.9),
                                        child: SlideTransition(
                                          position: _slide(0.5, 0.9),
                                          child: _GradientButton(
                                            label: 'Login',
                                            onTap: () {
                                              Navigator.of(context).pushAndRemoveUntil(
                                                PageRouteBuilder(
                                                  pageBuilder: (_, __, ___) =>
                                                      const HomeScreen(),
                                                  transitionDuration: const Duration(
                                                      milliseconds: 400),
                                                  transitionsBuilder:
                                                      (_, animation, __, child) =>
                                                          FadeTransition(
                                                    opacity: CurvedAnimation(
                                                        parent: animation,
                                                        curve: Curves.easeOut),
                                                    child: child,
                                                  ),
                                                ),
                                                (route) => false,
                                              );
                                            },
                                          ),
                                        ),
                                      ),

                                      const SizedBox(height: 20),

                                      // Sign up link
                                      FadeTransition(
                                        opacity: _fade(0.6, 1.0),
                                        child: Center(
                                          child: RichText(
                                            text: TextSpan(
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: Colors.white.withOpacity(0.7),
                                              ),
                                              children: [
                                                const TextSpan(
                                                    text: "Don't have an account? "),
                                                WidgetSpan(
                                                  child: GestureDetector(
                                                    onTap: _goToSignUp,
                                                    child: const Text(
                                                      'Signup',
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        fontWeight: FontWeight.w800,
                                                        color: Colors.white,
                                                        decoration:
                                                            TextDecoration.underline,
                                                        decorationColor: Colors.white,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 40),
                      ],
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
//  SIGN UP SCREEN
// ─────────────────────────────────────────────────────────────

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _enterCtrl;
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _obscurePass = true;
  bool _obscureConfirm = true;

  @override
  void initState() {
    super.initState();
    _enterCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();
  }

  @override
  void dispose() {
    _enterCtrl.dispose();
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  Animation<double> _fade(double start, double end) =>
      Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _enterCtrl,
          curve: Interval(start, end, curve: Curves.easeOut),
        ),
      );

  Animation<Offset> _slide(double start, double end) =>
      Tween<Offset>(begin: const Offset(0, 0.12), end: Offset.zero).animate(
        CurvedAnimation(
          parent: _enterCtrl,
          curve: Interval(start, end, curve: Curves.easeOutCubic),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
            // 🖼️ CHANGE BACKGROUND IMAGE HERE
            Image.asset('assets/images/onboard3.jpg', fit: BoxFit.cover),

            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x44000000), Color(0x99000000)],
                ),
              ),
            ),

            SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: AnimatedBuilder(
                  animation: _enterCtrl,
                  builder: (_, __) => Column(
                    children: [
                      const SizedBox(height: 20),

                      // Back button
                      FadeTransition(
                        opacity: _fade(0.0, 0.5),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: GestureDetector(
                            onTap: () => Navigator.of(context).pop(),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: BackdropFilter(
                                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                                child: Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: Colors.white.withOpacity(0.35),
                                      width: 1,
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.arrow_back_rounded,
                                    size: 20,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Glass card
                      FadeTransition(
                        opacity: _fade(0.05, 0.65),
                        child: SlideTransition(
                          position: _slide(0.05, 0.65),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(28),
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                              child: Container(
                                padding: const EdgeInsets.fromLTRB(28, 32, 28, 32),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(28),
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.35),
                                    width: 1.2,
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    FadeTransition(
                                      opacity: _fade(0.1, 0.6),
                                      child: SlideTransition(
                                        position: _slide(0.1, 0.6),
                                        child: const Text(
                                          'Sign Up',
                                          style: TextStyle(
                                            fontSize: 38,
                                            fontWeight: FontWeight.w800,
                                            color: Colors.white,
                                            letterSpacing: -1.0,
                                            height: 1.1,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    FadeTransition(
                                      opacity: _fade(0.15, 0.65),
                                      child: Text(
                                        'Create your account and start exploring',
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.white.withOpacity(0.7),
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ),

                                    const SizedBox(height: 24),

                                    FadeTransition(
                                      opacity: _fade(0.2, 0.7),
                                      child: SlideTransition(
                                        position: _slide(0.2, 0.7),
                                        child: _GlassField(
                                          controller: _nameCtrl,
                                          label: 'Full Name',
                                          icon: Icons.person_outline_rounded,
                                          textCapitalization: TextCapitalization.words,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 12),

                                    FadeTransition(
                                      opacity: _fade(0.28, 0.76),
                                      child: SlideTransition(
                                        position: _slide(0.28, 0.76),
                                        child: _GlassField(
                                          controller: _emailCtrl,
                                          label: 'Email Address',
                                          icon: Icons.mail_outline_rounded,
                                          keyboardType: TextInputType.emailAddress,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 12),

                                    FadeTransition(
                                      opacity: _fade(0.36, 0.82),
                                      child: SlideTransition(
                                        position: _slide(0.36, 0.82),
                                        child: _GlassField(
                                          controller: _passCtrl,
                                          label: 'Password',
                                          icon: Icons.lock_outline_rounded,
                                          obscure: _obscurePass,
                                          suffixIcon: GestureDetector(
                                            onTap: () => setState(
                                                () => _obscurePass = !_obscurePass),
                                            child: Icon(
                                              _obscurePass
                                                  ? Icons.visibility_off_outlined
                                                  : Icons.visibility_outlined,
                                              color: Colors.white60,
                                              size: 20,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 12),

                                    FadeTransition(
                                      opacity: _fade(0.43, 0.87),
                                      child: SlideTransition(
                                        position: _slide(0.43, 0.87),
                                        child: _GlassField(
                                          controller: _confirmCtrl,
                                          label: 'Confirm Password',
                                          icon: Icons.lock_outline_rounded,
                                          obscure: _obscureConfirm,
                                          suffixIcon: GestureDetector(
                                            onTap: () => setState(() =>
                                                _obscureConfirm = !_obscureConfirm),
                                            child: Icon(
                                              _obscureConfirm
                                                  ? Icons.visibility_off_outlined
                                                  : Icons.visibility_outlined,
                                              color: Colors.white60,
                                              size: 20,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),

                                    const SizedBox(height: 24),

                                    FadeTransition(
                                      opacity: _fade(0.5, 0.92),
                                      child: SlideTransition(
                                        position: _slide(0.5, 0.92),
                                        child: _GradientButton(
                                          label: 'Create Account',
                                          onTap: () {
                                            Navigator.of(context).pushAndRemoveUntil(
                                              PageRouteBuilder(
                                                pageBuilder: (_, __, ___) =>
                                                    const HomeScreen(),
                                                transitionDuration: const Duration(
                                                    milliseconds: 400),
                                                transitionsBuilder:
                                                    (_, animation, __, child) =>
                                                        FadeTransition(
                                                  opacity: CurvedAnimation(
                                                      parent: animation,
                                                      curve: Curves.easeOut),
                                                  child: child,
                                                ),
                                              ),
                                              (route) => false,
                                            );
                                          },
                                        ),
                                      ),
                                    ),

                                    const SizedBox(height: 20),

                                    // Divider
                                    FadeTransition(
                                      opacity: _fade(0.56, 0.96),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Divider(
                                              color: Colors.white.withOpacity(0.3),
                                              thickness: 1,
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 14),
                                            child: Text(
                                              'or continue with',
                                              style: TextStyle(
                                                color: Colors.white.withOpacity(0.55),
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Divider(
                                              color: Colors.white.withOpacity(0.3),
                                              thickness: 1,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    const SizedBox(height: 14),

                                    // Social buttons
                                    FadeTransition(
                                      opacity: _fade(0.62, 1.0),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: _GlassSocialButton(
                                              label: 'Google',
                                              icon: Icons.g_mobiledata_rounded,
                                              onTap: () {},
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: _GlassSocialButton(
                                              label: 'Apple',
                                              icon: Icons.apple_rounded,
                                              onTap: () {},
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    const SizedBox(height: 18),

                                    // Login link
                                    FadeTransition(
                                      opacity: _fade(0.68, 1.0),
                                      child: Center(
                                        child: RichText(
                                          text: TextSpan(
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: Colors.white.withOpacity(0.7),
                                            ),
                                            children: [
                                              const TextSpan(
                                                  text: 'Already have an account? '),
                                              WidgetSpan(
                                                child: GestureDetector(
                                                  onTap: () =>
                                                      Navigator.of(context).pop(),
                                                  child: const Text(
                                                    'Log in',
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      fontWeight: FontWeight.w800,
                                                      color: Colors.white,
                                                      decoration:
                                                          TextDecoration.underline,
                                                      decorationColor: Colors.white,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 40),
                    ],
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
//  SHARED WIDGETS
// ─────────────────────────────────────────────────────────────

class _GlassField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  final bool obscure;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final Widget? suffixIcon;

  const _GlassField({
    required this.controller,
    required this.label,
    required this.icon,
    this.obscure = false,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.12),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
          ),
          child: TextField(
            controller: controller,
            obscureText: obscure,
            keyboardType: keyboardType,
            textCapitalization: textCapitalization,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              hintText: label,
              hintStyle: TextStyle(
                color: Colors.white.withOpacity(0.5),
                fontSize: 15,
                fontWeight: FontWeight.w400,
              ),
              prefixIcon: Icon(icon, color: Colors.white60, size: 20),
              suffixIcon: suffixIcon,
              border: InputBorder.none,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            ),
          ),
        ),
      ),
    );
  }
}

class _GradientButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  const _GradientButton({required this.label, required this.onTap});

  @override
  State<_GradientButton> createState() => _GradientButtonState();
}

class _GradientButtonState extends State<_GradientButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _c;
  late Animation<double> _s;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 80));
    _s = Tween<double>(begin: 1.0, end: 0.97)
        .animate(CurvedAnimation(parent: _c, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _c.forward(),
      onTapUp: (_) {
        _c.reverse();
        widget.onTap();
      },
      onTapCancel: () => _c.reverse(),
      child: AnimatedBuilder(
        animation: _s,
        builder: (_, child) => Transform.scale(scale: _s.value, child: child),
        child: Container(
          width: double.infinity,
          height: 56,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF56AB2F), Color(0xFF2ECC71)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF56AB2F).withOpacity(0.4),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Center(
            child: Text(
              widget.label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.4,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GlassSocialButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  const _GlassSocialButton(
      {required this.label, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 22, color: Colors.white),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}