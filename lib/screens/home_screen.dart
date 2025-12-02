import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import '../providers/etiquetas_provider.dart';
import '../config/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 600;
    final isTablet = size.width >= 600 && size.width < 900;
    final double headerHeight = isMobile ? 450 : (isTablet ? 500 : 550);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: headerHeight,
            pinned: true,
            stretch: true,
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [
                StretchMode.zoomBackground,
                StretchMode.fadeTitle,
              ],
              background: Container(
                decoration: AppTheme.headerGradientDecoration,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: CustomPaint(
                        painter: DotPatternPainter(),
                      ),
                    ),
                    SafeArea(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          if (isMobile) {
                            return _buildMobileHeader(context);
                          } else if (isTablet) {
                            return _buildTabletHeader(context);
                          } else {
                            return _buildDesktopHeader(context);
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Column(
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: Padding(
                    padding: EdgeInsets.all(isMobile ? 20 : (isTablet ? 40 : 60)),
                    child: Column(
                      children: [
                        Text(
                          'Características Principales',
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                fontSize: isMobile ? 24 : 28,
                              ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 40),
                        _buildFeaturesGrid(context, isMobile),
                      ],
                    ),
                  ),
                ),

                // CTA Section mejorado
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 20 : (isTablet ? 40 : 80),
                    vertical: isMobile ? 40 : (isTablet ? 60 : 80),
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppTheme.lavender.withOpacity(0.1),
                        AppTheme.skyBlue.withOpacity(0.1),
                      ],
                    ),
                  ),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 800),
                    child: Column(
                      children: [
                        Text(
                          '¿Listo para comenzar?',
                          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                fontSize: isMobile ? 28 : 36,
                              ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'Empieza a crear etiquetas ahora, sin necesidad de registro',
                          style: TextStyle(
                            fontSize: isMobile ? 16 : 18,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 40),
                        Wrap(
                          spacing: 20,
                          runSpacing: 20,
                          alignment: WrapAlignment.center,
                          children: [
                            ElevatedButton.icon(
                              onPressed: () {
                                Provider.of<EtiquetasProvider>(context, listen: false)
                                    .usarComoInvitado();
                                Navigator.pushNamed(context, '/dashboard');
                              },
                              icon: const Icon(Icons.flash_on),
                              label: const Text('Comenzar Ahora'),
                              style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.symmetric(
                                  horizontal: isMobile ? 30 : 40,
                                  vertical: isMobile ? 16 : 20,
                                ),
                              ),
                            ),
                            OutlinedButton.icon(
                              onPressed: () => Navigator.pushNamed(context, '/registro'),
                              icon: const Icon(Icons.person_add),
                              label: const Text('Crear Cuenta'),
                              style: OutlinedButton.styleFrom(
                                padding: EdgeInsets.symmetric(
                                  horizontal: isMobile ? 30 : 40,
                                  vertical: isMobile ? 16 : 20,
                                ),
                              ),
                            ),
                            TextButton.icon(
                              onPressed: () => Navigator.pushNamed(context, '/login'),
                              icon: const Icon(Icons.login),
                              label: const Text('Iniciar Sesión'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                Container(
                  padding: const EdgeInsets.all(40),
                  color: Theme.of(context).colorScheme.surfaceVariant,
                  child: Column(
                    children: [
                      TextButton(
                        onPressed: () => Navigator.pushNamed(context, '/nosotros'),
                        child: const Text('Sobre Nosotros'),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '© 2024 Etiquetas Express. Todos los derechos reservados.',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: isMobile ? 11 : 12,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileHeader(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 100,
                height: 100,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: AppTheme.gradientShadow,
                ),
                child: Image.asset('assets/images/logo.png'),
              ),
              const SizedBox(height: 20),
              
              const Text(
                'Etiquetas Express',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 1,
                  shadows: [
                    Shadow(
                      color: Colors.black26,
                      offset: Offset(0, 3),
                      blurRadius: 6,
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Gestión profesional de etiquetas con códigos de barras',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white,
                    fontWeight: FontWeight.w300,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 20),
              
              SizedBox(
                height: 140,
                child: Lottie.asset(
                  'assets/animations/impresora.json',
                  fit: BoxFit.contain,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabletHeader(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 120,
                  height: 120,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: AppTheme.gradientShadow,
                  ),
                  child: Image.asset('assets/images/logo.png'),
                ),
                const SizedBox(width: 30),
                
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Etiquetas Express',
                        style: TextStyle(
                          fontSize: 38,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 1.1,
                          shadows: [
                            Shadow(
                              color: Colors.black26,
                              offset: Offset(0, 3),
                              blurRadius: 6,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Gestión profesional de etiquetas',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w300,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 180,
              child: Lottie.asset(
                'assets/animations/impresora.json',
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopHeader(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1400),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 130,
                height: 130,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(26),
                  boxShadow: AppTheme.gradientShadow,
                ),
                child: Image.asset('assets/images/logo.png'),
              ),
              const SizedBox(width: 40),
              
              Flexible(
                flex: 2,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Etiquetas Express',
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.2,
                        shadows: [
                          Shadow(
                            color: Colors.black26,
                            offset: Offset(0, 4),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Gestión profesional de etiquetas',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.w300,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 40),
              
              Flexible(
                flex: 1,
                child: SizedBox(
                  height: 200,
                  child: Lottie.asset(
                    'assets/animations/impresora.json',
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeaturesGrid(BuildContext context, bool isMobile) {
    final features = [
      _FeatureData(
        animationPath: 'assets/animations/anim1.json',
        title: 'Rápido y Eficiente',
        description: 'Crea etiquetas en segundos con nuestra interfaz intuitiva',
        color: AppTheme.skyBlue,
      ),
      _FeatureData(
        animationPath: 'assets/animations/anim2.json',
        title: 'Códigos de Barras',
        description: 'Soporte para QR, EAN-13, Code 128 y más formatos',
        color: AppTheme.mediumPurple,
      ),
      _FeatureData(
        animationPath: 'assets/animations/anim3.json',
        title: 'Sin Registro',
        description: 'Comienza a usar la app inmediatamente, sin crear cuenta',
        color: Colors.green,
      ),
      _FeatureData(
        animationPath: 'assets/animations/anim4.json',
        title: 'Personalizable',
        description: 'Elige entre múltiples colores y categorías',
        color: Colors.orange,
      ),
    ];

    final screenWidth = MediaQuery.of(context).size.width;
    int crossAxisCount;
    double childAspectRatio;

    if (screenWidth < 600) {
      crossAxisCount = 1;
      childAspectRatio = 1.4;
    } else if (screenWidth < 900) {
      crossAxisCount = 2;
      childAspectRatio = 1.2;
    } else {
      crossAxisCount = 2;
      childAspectRatio = 1.3;
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: childAspectRatio,
      ),
      itemCount: features.length,
      itemBuilder: (context, index) {
        final feature = features[index];
        return _buildFeatureCard(context, feature);
      },
    );
  }

  Widget _buildFeatureCard(BuildContext context, _FeatureData feature) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;
    
    return Card(
      child: Padding(
        padding: EdgeInsets.all(isMobile ? 20 : 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Lottie.asset(
                feature.animationPath,
                width: isMobile ? 100 : 120,
                height: isMobile ? 100 : 120,
                fit: BoxFit.contain,
              ),
            ),
            SizedBox(height: isMobile ? 12 : 16),
            Text(
              feature.title,
              style: TextStyle(
                fontSize: isMobile ? 18 : 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: isMobile ? 6 : 8),
            Flexible(
              child: Text(
                feature.description,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: isMobile ? 13 : 14,
                ),
                textAlign: TextAlign.center,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureData {
  final String animationPath;
  final String title;
  final String description;
  final Color color;

  _FeatureData({
    required this.animationPath,
    required this.title,
    required this.description,
    required this.color,
  });
}

class DotPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.05)
      ..style = PaintingStyle.fill;

    const double spacing = 30;
    const double dotRadius = 2;

    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), dotRadius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}