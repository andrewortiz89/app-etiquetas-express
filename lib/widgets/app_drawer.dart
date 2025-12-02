import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/etiquetas_provider.dart';
import '../config/app_theme.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<EtiquetasProvider>(context);
    
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: AppTheme.headerGradientDecoration,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CircleAvatar(
                  radius: 35,
                  backgroundColor: Colors.white,
                  child: Text(
                    provider.modoInvitado
                        ? 'I'
                        : provider.userEmail?.substring(0, 1).toUpperCase() ?? 'U',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryPurple,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  provider.modoInvitado
                      ? 'Modo Invitado'
                      : provider.userEmail ?? 'Usuario',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (provider.modoInvitado)
                  const Text(
                    'Crea una cuenta para guardar tus datos',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildDrawerItem(
                  context,
                  Icons.dashboard,
                  'Dashboard',
                  '/dashboard',
                  AppTheme.primaryPurple,
                ),
                _buildDrawerItem(
                  context,
                  Icons.add_circle,
                  'Crear Etiqueta',
                  '/crear-etiqueta',
                  AppTheme.mediumPurple,
                ),
                const Divider(),
                _buildDrawerItem(
                  context,
                  Icons.home,
                  'Inicio',
                  '/home',
                  AppTheme.lavender,
                ),
                _buildDrawerItem(
                  context,
                  Icons.info,
                  'Nosotros',
                  '/nosotros',
                  AppTheme.skyBlue,
                ),
                const Divider(),
                
                // Opciones según el modo
                if (provider.modoInvitado) ...[
                  ListTile(
                    leading: const Icon(Icons.person_add, color: Colors.green),
                    title: const Text(
                      'Crear Cuenta',
                      style: TextStyle(color: Colors.green),
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, '/registro');
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.login, color: Colors.blue),
                    title: const Text(
                      'Iniciar Sesión',
                      style: TextStyle(color: Colors.blue),
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, '/login');
                    },
                  ),
                ] else ...[
                  ListTile(
                    leading: const Icon(Icons.logout, color: Colors.red),
                    title: const Text(
                      'Cerrar Sesión',
                      style: TextStyle(color: Colors.red),
                    ),
                    onTap: () {
                      _showLogoutDialog(context);
                    },
                  ),
                ],
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppTheme.primaryPurple.withOpacity(0.05),
                  Colors.transparent,
                ],
              ),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.qr_code, size: 16, color: AppTheme.primaryPurple),
                    const SizedBox(width: 8),
                    Text(
                      'Con soporte de códigos de barras',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Versión 1.0.0',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(
    BuildContext context,
    IconData icon,
    String title,
    String route,
    Color color,
  ) {
    final isCurrentRoute = ModalRoute.of(context)?.settings.name == route;
    
    return ListTile(
      leading: Icon(
        icon,
        color: isCurrentRoute ? color : Colors.grey[600],
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isCurrentRoute ? color : Colors.grey[800],
          fontWeight: isCurrentRoute ? FontWeight.bold : null,
        ),
      ),
      selected: isCurrentRoute,
      selectedTileColor: color.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      onTap: () {
        Navigator.pop(context);
        if (!isCurrentRoute) {
          Navigator.pushReplacementNamed(context, route);
        }
      },
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cerrar Sesión'),
        content: const Text('¿Estás seguro de que deseas cerrar sesión?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Provider.of<EtiquetasProvider>(context, listen: false).logout();
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/home',
                (route) => false,
              );
            },
            style: TextButton.styleFrom(
              foregroundColor: Colors.red,
            ),
            child: const Text('Cerrar Sesión'),
          ),
        ],
      ),
    );
  }
}