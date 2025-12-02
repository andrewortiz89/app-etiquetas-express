import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../config/app_theme.dart'; // ← IMPORT NECESARIO

class NosotrosScreen extends StatelessWidget {
  const NosotrosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 900;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sobre Nosotros'),
        flexibleSpace: Container(
          decoration: AppTheme.headerGradientDecoration,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(isMobile ? 40 : 80),
              decoration: AppTheme.headerGradientDecoration,
              child: Column(
                children: [
                  // Animación Lottie en lugar del icono
                  SizedBox(
                    height: isMobile ? 120 : 150,
                    child: Lottie.asset(
                      'assets/animations/Barcode.json',
                      fit: BoxFit.contain,
                       repeat: true,           // Repetir en loop
                       reverse: false,         // No invertir
                       animate: true,          // Animar automáticamente
                       width: 200,            // Ancho fijo (opcional)
                       height: 150, 
                    ),
                    
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Etiquetas Express',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Innovación en gestión de etiquetas',
                    style: TextStyle(color: Colors.white70, fontSize: 18),
                  ),
                ],
              ),
            ),

            // Contenido
            Padding(
              padding: EdgeInsets.all(isMobile ? 20 : 60),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSection(
                      context,
                      '¿Quiénes somos?',
                      'En Etiquetas Express, estamos comprometidos con la excelencia en la creación de software innovador diseñado para transformar la manera en que las empresas gestionan sus operaciones y optimizan sus procesos.',
                      Icons.rocket_launch,
                      AppTheme.primaryPurple,
                    ),
                    _buildSection(
                      context,
                      'Nuestra Misión',
                      'Desde nuestra fundación, nos hemos dedicado a ofrecer soluciones de software robustas y personalizadas que permiten a nuestros clientes alcanzar nuevos niveles de eficiencia y competitividad en sus respectivos mercados.',
                      Icons.psychology,
                      AppTheme.mediumPurple,
                    ),
                    _buildSection(
                      context,
                      'Nuestro Equipo',
                      'Nuestro equipo está formado por profesionales apasionados y expertos en desarrollo de software, diseño de interfaces y soluciones tecnológicas avanzadas. Nos enorgullece contar con un equipo diverso y talentoso.',
                      Icons.group,
                      AppTheme.lavender,
                    ),
                    _buildSection(
                      context,
                      'Nuestros Valores',
                      'Valoramos la innovación, la integridad y el compromiso con nuestros clientes. Estamos aquí para escuchar y entender las necesidades únicas de cada cliente, asegurándonos de ofrecer soluciones que superen sus expectativas.',
                      Icons.favorite,
                      AppTheme.skyBlue,
                    ),
                    const SizedBox(height: 40),
                    Center(
                      child: ElevatedButton(
                        onPressed: () =>
                            Navigator.pushNamed(context, '/registro'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 50,
                            vertical: 20,
                          ),
                        ),
                        child: const Text('¡Únete a Nosotros!'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(
    BuildContext context,
    String title,
    String content,
    IconData icon,
    Color color,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              color.withOpacity(0.05),
              Colors.white,
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      icon,
                      size: 32,
                      color: color,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                content,
                style: const TextStyle(fontSize: 16, height: 1.6),
              ),
            ],
          ),
        ),
      ),
    );
  }
}