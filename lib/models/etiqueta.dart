import 'package:uuid/uuid.dart';

enum TipoCodigoBarras {
  code128,
  code39,
  ean13,
  ean8,
  qr,
  dataMatrix,
  pdf417,
  ninguno
}

class Etiqueta {
  final String id;
  final String nombre;
  final String contenido;
  final String categoria;
  final DateTime fechaCreacion;
  final String? color;
  final String? icono;
  
  // Nuevos campos para códigos de barras
  final TipoCodigoBarras tipoCodigoBarras;
  final String? codigoBarras; // El valor del código

  Etiqueta({
    String? id,
    required this.nombre,
    required this.contenido,
    required this.categoria,
    DateTime? fechaCreacion,
    this.color,
    this.icono,
    this.tipoCodigoBarras = TipoCodigoBarras.ninguno,
    this.codigoBarras,
  })  : id = id ?? const Uuid().v4(),
        fechaCreacion = fechaCreacion ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'id': id,
        'nombre': nombre,
        'contenido': contenido,
        'categoria': categoria,
        'fechaCreacion': fechaCreacion.toIso8601String(),
        'color': color,
        'icono': icono,
        'tipoCodigoBarras': tipoCodigoBarras.name,
        'codigoBarras': codigoBarras,
      };

  factory Etiqueta.fromJson(Map<String, dynamic> json) => Etiqueta(
        id: json['id'],
        nombre: json['nombre'],
        contenido: json['contenido'],
        categoria: json['categoria'],
        fechaCreacion: DateTime.parse(json['fechaCreacion']),
        color: json['color'],
        icono: json['icono'],
        tipoCodigoBarras: json['tipoCodigoBarras'] != null
            ? TipoCodigoBarras.values.firstWhere(
                (e) => e.name == json['tipoCodigoBarras'],
                orElse: () => TipoCodigoBarras.ninguno,
              )
            : TipoCodigoBarras.ninguno,
        codigoBarras: json['codigoBarras'],
      );

  Etiqueta copyWith({
    String? nombre,
    String? contenido,
    String? categoria,
    String? color,
    String? icono,
    TipoCodigoBarras? tipoCodigoBarras,
    String? codigoBarras,
  }) =>
      Etiqueta(
        id: id,
        nombre: nombre ?? this.nombre,
        contenido: contenido ?? this.contenido,
        categoria: categoria ?? this.categoria,
        fechaCreacion: fechaCreacion,
        color: color ?? this.color,
        icono: icono ?? this.icono,
        tipoCodigoBarras: tipoCodigoBarras ?? this.tipoCodigoBarras,
        codigoBarras: codigoBarras ?? this.codigoBarras,
      );

  // Método helper para obtener el nombre legible del tipo de código
  String get nombreTipoCodigoBarras {
    switch (tipoCodigoBarras) {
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

  bool get tieneCodigoBarras =>
      tipoCodigoBarras != TipoCodigoBarras.ninguno &&
      codigoBarras != null &&
      codigoBarras!.isNotEmpty;
}