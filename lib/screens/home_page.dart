import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'cartelera_screen.dart';

/// Pantalla de entrada (Home Page / Splash animado).
/// Punto de acceso al sistema. Tras la animación navega automáticamente
/// a la cartelera, sin requerir interacción del usuario.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late final AnimationController _entryController;
  late final AnimationController _pulseController;

  late final Animation<double> _logoScale;
  late final Animation<double> _logoRotate;
  late final Animation<double> _titleOpacity;
  late final Animation<Offset> _titleSlide;
  late final Animation<double> _subtitleOpacity;
  late final Animation<double> _progressOpacity;

  @override
  void initState() {
    super.initState();

    // Animación de entrada (una sola vez).
    _entryController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    // Pulso continuo del logo (halo).
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: true);

    _logoScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(begin: 0.0, end: 1.15)
            .chain(CurveTween(curve: Curves.easeOutBack)),
        weight: 70,
      ),
      TweenSequenceItem(
        tween: Tween(begin: 1.15, end: 1.0)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 30,
      ),
    ]).animate(
      CurvedAnimation(
          parent: _entryController, curve: const Interval(0.0, 0.45)),
    );

    _logoRotate = Tween<double>(begin: -0.35, end: 0.0).animate(
      CurvedAnimation(
          parent: _entryController, curve: const Interval(0.0, 0.45,
              curve: Curves.easeOutBack)),
    );

    _titleSlide = Tween<Offset>(
      begin: const Offset(0, 0.4),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
          parent: _entryController,
          curve: const Interval(0.35, 0.7, curve: Curves.easeOutCubic)),
    );

    _titleOpacity = CurvedAnimation(
        parent: _entryController, curve: const Interval(0.35, 0.7));

    _subtitleOpacity = CurvedAnimation(
        parent: _entryController, curve: const Interval(0.6, 0.85));

    _progressOpacity = CurvedAnimation(
        parent: _entryController, curve: const Interval(0.8, 1.0));

    _entryController.forward();

    // Navegación automática a la cartelera tras unos segundos.
    Future.delayed(const Duration(milliseconds: 3800), _goToCartelera);
  }

  void _goToCartelera() {
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 700),
        pageBuilder: (_, animation, __) => const CarteleraScreen(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.06),
                end: Offset.zero,
              ).animate(CurvedAnimation(
                parent: animation,
                curve: Curves.easeOutCubic,
              )),
              child: child,
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _entryController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.heroGradient),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Spacer(flex: 3),
                _buildLogoBadge(),
                const SizedBox(height: 40),
                _buildTitle(),
                const SizedBox(height: 20),
                _buildSubtitle(),
                const Spacer(flex: 3),
                _buildLoader(),
                const SizedBox(height: 48),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogoBadge() {
    return AnimatedBuilder(
      animation: Listenable.merge([_entryController, _pulseController]),
      builder: (context, child) {
        final pulse = 0.85 + (_pulseController.value * 0.35);
        return Transform.rotate(
          angle: _logoRotate.value,
          child: Transform.scale(
            scale: _logoScale.value,
            child: Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                gradient: AppColors.accentGradient,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.accent.withValues(alpha: 0.5 * pulse),
                    blurRadius: 40 * pulse,
                    spreadRadius: 4 * pulse,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: const Icon(
                Icons.movie_filter_rounded,
                color: Color(0xFF1B1530),
                size: 52,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTitle() {
    return SlideTransition(
      position: _titleSlide,
      child: FadeTransition(
        opacity: _titleOpacity,
        child: const Text(
          "Movie\nExplorer",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 54,
            height: 1.05,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
            letterSpacing: -1,
          ),
        ),
      ),
    );
  }

  Widget _buildSubtitle() {
    return FadeTransition(
      opacity: _subtitleOpacity,
      child: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 8),
        child: Text(
          "Descubre la cartelera del momento. "
          "Explora, califica y sumérgete en las mejores historias del cine.",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            height: 1.5,
            color: AppColors.textSecondary,
          ),
        ),
      ),
    );
  }

  Widget _buildLoader() {
    return FadeTransition(
      opacity: _progressOpacity,
      child: Column(
        children: [
          SizedBox(
            width: 34,
            height: 34,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              valueColor:
                  const AlwaysStoppedAnimation<Color>(AppColors.accent),
              backgroundColor: AppColors.surface.withValues(alpha: 0.4),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            "Cargando cartelera…",
            style: TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}
