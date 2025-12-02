import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:barcode_widget/barcode_widget.dart';
import '../providers/etiquetas_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/app_drawer.dart';
import '../models/etiqueta.dart';
import '../config/app_theme.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        flexibleSpace: Container(
          decoration: AppTheme.headerGradientDecoration,
        ),
        actions: [
          Consumer<ThemeProvider>(
            builder: (context, themeProvider, _) => IconButton(
              icon: Icon(
                themeProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode,
              ),
              onPressed: () => themeProvider.toggleTheme(),
            ),
          ),
        ],
      ),
      drawer: const AppDrawer(),
      body: Consumer<EtiquetasProvider>(
        builder: (context, provider, _) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildStatsCard(context, provider),
                const SizedBox(height: 24),
                
                Text(
                  'Acciones Rápidas',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 16),
                _buildQuickActions(context),
                const SizedBox(height: 24),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Etiquetas Recientes',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    if (provider.etiquetas.isNotEmpty)
                      TextButton(
                        onPressed: () {
                          // Ver todas
                        },
                        child: const Text('Ver todas'),
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                
                if (provider.etiquetas.isEmpty)
                  _buildEmptyState(context)
                else
                  _buildEtiquetasList(context, provider.etiquetasRecientes),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, '/crear-etiqueta'),
        icon: const Icon(Icons.add),
        label: const Text('Nueva Etiqueta'),
      ),
    );
  }

  Widget _buildStatsCard(BuildContext context, EtiquetasProvider provider) {
    return Card(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppTheme.primaryPurple.withOpacity(0.1),
              AppTheme.lavender.withOpacity(0.1),
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: AppTheme.primaryPurple,
                    child: Text(
                      provider.modoInvitado
                          ? 'I'
                          : provider.userEmail?.substring(0, 1).toUpperCase() ?? 'U',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          '¡Bienvenido!',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          provider.modoInvitado
                              ? 'Modo Invitado'
                              : provider.userEmail ?? 'Usuario',
                          style: TextStyle(
                            color: AppTheme.primaryPurple,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatItem(
                    context,
                    Icons.label,
                    '${provider.etiquetas.length}',
                    'Total',
                    AppTheme.primaryPurple,
                  ),
                  _buildStatItem(
                    context,
                    Icons.qr_code,
                    '${provider.etiquetasConCodigoBarras.length}',
                    'Con Código',
                    AppTheme.mediumPurple,
                  ),
                  _buildStatItem(
                    context,
                    Icons.category,
                    '${_getCategorias(provider).length}',
                    'Categorías',
                    AppTheme.lavender,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context,
    IconData icon,
    String value,
    String label,
    Color color,
  ) {
    return Column(
      children: [
        Icon(icon, size: 32, color: color),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      childAspectRatio: 1.5,
      children: [
        _buildActionCard(
          context,
          'Crear Nueva',
          Icons.add_circle,
          AppTheme.primaryPurple,
          () => Navigator.pushNamed(context, '/crear-etiqueta'),
        ),
        _buildActionCard(
          context,
          'Con Código',
          Icons.qr_code_scanner,
          AppTheme.mediumPurple,
          () => Navigator.pushNamed(context, '/crear-etiqueta'),
        ),
        _buildActionCard(
          context,
          'Exportar',
          Icons.download,
          AppTheme.lavender,
          () {},
        ),
        _buildActionCard(
          context,
          'Configuración',
          Icons.settings,
          AppTheme.skyBlue,
          () {},
        ),
      ],
    );
  }

  Widget _buildActionCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color.withOpacity(0.1),
                color.withOpacity(0.05),
              ],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 36, color: color),
                const SizedBox(height: 8),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            Icon(
              Icons.label_off,
              size: 80,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'No hay etiquetas aún',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.grey[600],
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Crea tu primera etiqueta para comenzar',
              style: TextStyle(color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEtiquetasList(BuildContext context, List<Etiqueta> etiquetas) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: etiquetas.length,
      itemBuilder: (context, index) {
        final etiqueta = etiquetas[index];
        return _buildEtiquetaCard(context, etiqueta);
      },
    );
  }

  Widget _buildEtiquetaCard(BuildContext context, Etiqueta etiqueta) {
    final dateFormat = DateFormat('dd/MM/yyyy HH:mm');
    
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: etiqueta.color != null
              ? Color(int.parse(etiqueta.color!))
              : AppTheme.primaryPurple,
          child: Icon(
            etiqueta.tieneCodigoBarras ? Icons.qr_code : Icons.label,
            color: Colors.white,
          ),
        ),
        title: Text(
          etiqueta.nombre,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(etiqueta.contenido, maxLines: 1, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 4),
            Wrap(
              spacing: 8,
              children: [
                Text(
                  etiqueta.categoria,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                if (etiqueta.tieneCodigoBarras) ...[
                  Text('•', style: TextStyle(color: Colors.grey[600])),
                  Text(
                    etiqueta.nombreTipoCodigoBarras,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppTheme.mediumPurple,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
                Text('•', style: TextStyle(color: Colors.grey[600])),
                Text(
                  dateFormat.format(etiqueta.fechaCreacion),
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
          ],
        ),
        trailing: PopupMenuButton(
          itemBuilder: (context) => [
            const PopupMenuItem(value: 'edit', child: Text('Editar')),
            const PopupMenuItem(value: 'delete', child: Text('Eliminar')),
          ],
          onSelected: (value) {
            if (value == 'delete') {
              _showDeleteDialog(context, etiqueta);
            }
          },
        ),
        onTap: () {
          _showEtiquetaDetails(context, etiqueta);
        },
      ),
    );
  }

  void _showEtiquetaDetails(BuildContext context, Etiqueta etiqueta) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(etiqueta.nombre),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Contenido: ${etiqueta.contenido}'),
              const SizedBox(height: 8),
              Text('Categoría: ${etiqueta.categoria}'),
              const SizedBox(height: 8),
              Text('Creada: ${DateFormat('dd/MM/yyyy').format(etiqueta.fechaCreacion)}'),
              if (etiqueta.tieneCodigoBarras) ...[
                const SizedBox(height: 16),
                const Divider(),
                const SizedBox(height: 8),
                Text(
                  'Código: ${etiqueta.nombreTipoCodigoBarras}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: _buildBarcodeWidget(etiqueta),
                ),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  Widget _buildBarcodeWidget(Etiqueta etiqueta) {
    try {
      return BarcodeWidget(
        barcode: _getBarcodeType(etiqueta.tipoCodigoBarras),
        data: etiqueta.codigoBarras!,
        width: 200,
        height: 80,
        drawText: true,
      );
    } catch (e) {
      return const Text('Error al generar código');
    }
  }

  Barcode _getBarcodeType(TipoCodigoBarras tipo) {
    switch (tipo) {
      case TipoCodigoBarras.code128:
        return Barcode.code128();
      case TipoCodigoBarras.code39:
        return Barcode.code39();
      case TipoCodigoBarras.ean13:
        return Barcode.ean13();
      case TipoCodigoBarras.ean8:
        return Barcode.ean8();
      case TipoCodigoBarras.qr:
        return Barcode.qrCode();
      case TipoCodigoBarras.dataMatrix:
        return Barcode.dataMatrix();
      case TipoCodigoBarras.pdf417:
        return Barcode.pdf417();
      default:
        return Barcode.code128();
    }
  }

  void _showDeleteDialog(BuildContext context, Etiqueta etiqueta) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar etiqueta'),
        content: Text('¿Estás seguro de eliminar "${etiqueta.nombre}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Provider.of<EtiquetasProvider>(context, listen: false)
                  .eliminarEtiqueta(etiqueta.id);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Etiqueta eliminada')),
              );
            },
            child: const Text('Eliminar', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Set<String> _getCategorias(EtiquetasProvider provider) {
    return provider.etiquetas.map((e) => e.categoria).toSet();
  }
}