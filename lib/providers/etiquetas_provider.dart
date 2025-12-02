import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/etiqueta.dart';

class EtiquetasProvider extends ChangeNotifier {
  List<Etiqueta> _etiquetas = [];
  bool _isLoggedIn = false;
  String? _userEmail;
  bool _modoInvitado = true; // Por defecto en modo invitado

  List<Etiqueta> get etiquetas => _etiquetas;
  bool get isLoggedIn => _isLoggedIn;
  String? get userEmail => _userEmail;
  bool get modoInvitado => _modoInvitado;

  EtiquetasProvider() {
    _loadData();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    
    // Cargar estado de sesión
    _isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    _userEmail = prefs.getString('userEmail');
    _modoInvitado = prefs.getBool('modoInvitado') ?? true;
    
    // Cargar etiquetas (disponibles con o sin login)
    final etiquetasJson = prefs.getString('etiquetas');
    if (etiquetasJson != null) {
      final List<dynamic> decoded = json.decode(etiquetasJson);
      _etiquetas = decoded.map((e) => Etiqueta.fromJson(e)).toList();
    }
    
    notifyListeners();
  }

  Future<void> _saveEtiquetas() async {
    final prefs = await SharedPreferences.getInstance();
    final etiquetasJson = json.encode(_etiquetas.map((e) => e.toJson()).toList());
    await prefs.setString('etiquetas', etiquetasJson);
  }

  Future<void> login(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', true);
    await prefs.setString('userEmail', email);
    await prefs.setBool('modoInvitado', false);
    
    _isLoggedIn = true;
    _userEmail = email;
    _modoInvitado = false;
    notifyListeners();
  }

  Future<void> registro(String email, String password) async {
    await login(email, password);
  }

  Future<void> usarComoInvitado() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('modoInvitado', true);
    await prefs.setBool('isLoggedIn', false);
    
    _modoInvitado = true;
    _isLoggedIn = false;
    _userEmail = null;
    notifyListeners();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('isLoggedIn');
    await prefs.remove('userEmail');
    await prefs.setBool('modoInvitado', true);
    
    _isLoggedIn = false;
    _userEmail = null;
    _modoInvitado = true;
    notifyListeners();
  }

  void agregarEtiqueta(Etiqueta etiqueta) {
    _etiquetas.insert(0, etiqueta);
    _saveEtiquetas();
    notifyListeners();
  }

  void actualizarEtiqueta(Etiqueta etiqueta) {
    final index = _etiquetas.indexWhere((e) => e.id == etiqueta.id);
    if (index != -1) {
      _etiquetas[index] = etiqueta;
      _saveEtiquetas();
      notifyListeners();
    }
  }

  void eliminarEtiqueta(String id) {
    _etiquetas.removeWhere((e) => e.id == id);
    _saveEtiquetas();
    notifyListeners();
  }

  List<Etiqueta> get etiquetasRecientes {
    final sorted = List<Etiqueta>.from(_etiquetas)
      ..sort((a, b) => b.fechaCreacion.compareTo(a.fechaCreacion));
    return sorted.take(5).toList();
  }

  // Filtrar etiquetas con códigos de barras
  List<Etiqueta> get etiquetasConCodigoBarras {
    return _etiquetas.where((e) => e.tieneCodigoBarras).toList();
  }

  // Filtrar por tipo de código de barras
  List<Etiqueta> etiquetasPorTipoCodigo(TipoCodigoBarras tipo) {
    return _etiquetas.where((e) => e.tipoCodigoBarras == tipo).toList();
  }
}