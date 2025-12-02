import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:barcode_widget/barcode_widget.dart';
import '../providers/etiquetas_provider.dart';
import '../models/etiqueta.dart';
import '../config/app_theme.dart';

class CrearEtiquetaScreen extends StatefulWidget {
  const CrearEtiquetaScreen({super.key});

  @override
  State<CrearEtiquetaScreen> createState() => _CrearEtiquetaScreenState();
}

class _CrearEtiquetaScreenState extends State<CrearEtiquetaScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _contenidoController = TextEditingController();
  final _codigoBarrasController = TextEditingController();
  
  String _categoriaSeleccionada = 'Producto';
  Color _colorSeleccionado = AppTheme.primaryPurple;
  TipoCodigoBarras _tipoCodigoSeleccionado = TipoCodigoBarras.ninguno;
  
  final List<String> _categorias = [
    'Producto',
    'Envío',
    'Promoción',
    'Advertencia',
    'Información',
    'Otro',
  ];
  
  final List<Color> _colores = [
    AppTheme.primaryPurple,
    AppTheme.mediumPurple,
    AppTheme.lavender,
    AppTheme.skyBlue,
    Colors.green,
    Colors.orange,
    Colors.red,
    Colors.pink,
  ];

  @override
  void dispose() {
    _nombreController.dispose();
    _contenidoController.dispose();
    _codigoBarrasController.dispose();
    super.dispose();
  }

  void _guardarEtiqueta() {
    if (_formKey.currentState!.validate()) {
      final nuevaEtiqueta = Etiqueta(
        nombre: _nombreController.text.trim(),
        contenido: _contenidoController.text.trim(),
        categoria: _categoriaSeleccionada,
        color: _colorSeleccionado.value.toString(),
        tipoCodigoBarras: _tipoCodigoSeleccionado,
        codigoBarras: _codigoBarrasController.text.trim().isNotEmpty
            ? _codigoBarrasController.text.trim()
            : null,
      );

      Provider.of<EtiquetasProvider>(context, listen: false)
          .agregarEtiqueta(nuevaEtiqueta);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Etiqueta creada exitosamente'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Crear Nueva Etiqueta'),
        flexibleSpace: Container(
          decoration: AppTheme.headerGradientDecoration,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Vista previa
              _buildPreview(),
              const SizedBox(height: 24),
              
              // Nombre
              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(
                  labelText: 'Nombre de la etiqueta',
                  hintText: 'Ej: Producto Especial',
                  prefixIcon: Icon(Icons.title),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Por favor ingresa un nombre';
                  }
                  return null;
                },
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 16),
              
              // Contenido
              TextFormField(
                controller: _contenidoController,
                decoration: const InputDecoration(
                  labelText: 'Contenido',
                  hintText: 'Ej: Información del producto',
                  prefixIcon: Icon(Icons.description),
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Por favor ingresa el contenido';
                  }
                  return null;
                },
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 16),
              
              // Categoría
              DropdownButtonFormField<String>(
                value: _categoriaSeleccionada,
                decoration: const InputDecoration(
                  labelText: 'Categoría',
                  prefixIcon: Icon(Icons.category),
                ),
                items: _categorias.map((categoria) {
                  return DropdownMenuItem(
                    value: categoria,
                    child: Text(categoria),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _categoriaSeleccionada = value!;
                  });
                },
              ),
              const SizedBox(height: 24),
              
              // Selector de tipo de código de barras
              Text(
                'Tipo de Código de Barras',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: TipoCodigoBarras.values.map((tipo) {
                  final isSelected = _tipoCodigoSeleccionado == tipo;
                  return FilterChip(
                    label: Text(_getNombreTipoCodigo(tipo)),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        _tipoCodigoSeleccionado = tipo;
                        if (tipo == TipoCodigoBarras.ninguno) {
                          _codigoBarrasController.clear();
                        }
                      });
                    },
                    selectedColor: AppTheme.lavender.withOpacity(0.3),
                    checkmarkColor: AppTheme.primaryPurple,
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              
              // Campo para código de barras
              if (_tipoCodigoSeleccionado != TipoCodigoBarras.ninguno)
                TextFormField(
                  controller: _codigoBarrasController,
                  decoration: InputDecoration(
                    labelText: 'Valor del código',
                    hintText: _getHintCodigo(_tipoCodigoSeleccionado),
                    prefixIcon: const Icon(Icons.qr_code),
                  ),
                  validator: (value) {
                    if (_tipoCodigoSeleccionado != TipoCodigoBarras.ninguno &&
                        (value == null || value.trim().isEmpty)) {
                      return 'Ingresa el valor del código';
                    }
                    return null;
                  },
                  onChanged: (_) => setState(() {}),
                ),
              const SizedBox(height: 24),
              
              // Selector de color
              Text(
                'Color de la etiqueta',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: _colores.map((color) {
                  final isSelected = _colorSeleccionado == color;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _colorSeleccionado = color;
                      });
                    },
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected ? Colors.black : Colors.transparent,
                          width: 3,
                        ),
                        boxShadow: [
                          if (isSelected)
                            BoxShadow(
                              color: color.withOpacity(0.5),
                              blurRadius: 8,
                              spreadRadius: 2,
                            ),
                        ],
                      ),
                      child: isSelected
                          ? const Icon(Icons.check, color: Colors.white)
                          : null,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 32),
              
              // Botón guardar
              ElevatedButton.icon(
                onPressed: _guardarEtiqueta,
                icon: const Icon(Icons.save),
                label: const Text(
                  'Guardar Etiqueta',
                  style: TextStyle(fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPreview() {
    return Card(
      elevation: 4,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              _colorSeleccionado.withOpacity(0.7),
              _colorSeleccionado,
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.label, color: Colors.white, size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    _nombreController.text.isEmpty
                        ? 'Vista Previa'
                        : _nombreController.text,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              _contenidoController.text.isEmpty
                  ? 'El contenido de tu etiqueta aparecerá aquí'
                  : _contenidoController.text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _categoriaSeleccionada,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (_tipoCodigoSeleccionado != TipoCodigoBarras.ninguno) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.qr_code, size: 14, color: Colors.white),
                        const SizedBox(width: 4),
                        Text(
                          _getNombreTipoCodigo(_tipoCodigoSeleccionado),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
            // Vista previa del código de barras
            if (_tipoCodigoSeleccionado != TipoCodigoBarras.ninguno &&
                _codigoBarrasController.text.trim().isNotEmpty) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: _buildBarcodePreview(),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildBarcodePreview() {
    try {
      return BarcodeWidget(
        barcode: _getBarcodeType(_tipoCodigoSeleccionado),
        data: _codigoBarrasController.text.trim(),
        width: 200,
        height: 80,
        drawText: true,
        errorBuilder: (context, error) => const Text(
          'Código inválido',
          style: TextStyle(color: Colors.red),
        ),
      );
    } catch (e) {
      return const Text(
        'Código inválido',
        style: TextStyle(color: Colors.red),
      );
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

  String _getNombreTipoCodigo(TipoCodigoBarras tipo) {
    switch (tipo) {
      case TipoCodigoBarras.code128:
        return 'Code 128';
      case TipoCodigoBarras.code39:
        return 'Code 39';
      case TipoCodigoBarras.ean13:
        return 'EAN-13';
      case TipoCodigoBarras.ean8:
        return 'EAN-8';
      case TipoCodigoBarras.qr:
        return 'QR Code';
      case TipoCodigoBarras.dataMatrix:
        return 'Data Matrix';
      case TipoCodigoBarras.pdf417:
        return 'PDF417';
      case TipoCodigoBarras.ninguno:
        return 'Sin código';
    }
  }

  String _getHintCodigo(TipoCodigoBarras tipo) {
    switch (tipo) {
      case TipoCodigoBarras.ean13:
        return 'Ej: 1234567890123 (13 dígitos)';
      case TipoCodigoBarras.ean8:
        return 'Ej: 12345678 (8 dígitos)';
      case TipoCodigoBarras.qr:
        return 'Cualquier texto o URL';
      default:
        return 'Ingresa el código';
    }
  }
}