# 🏷️ Etiquetas Express

> Sistema profesional de gestión de etiquetas construido con Flutter

[![Flutter](https://img.shields.io/badge/Flutter-3.24-02569B?logo=flutter)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-3.5-0175C2?logo=dart)](https://dart.dev/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Deploy](https://github.com/andrewortiz89/app-etiquetas-express/actions/workflows/deploy.yml/badge.svg)](https://github.com/andrewortiz89/app-etiquetas-express/actions)

## 🚀 Demo en Vivo

**[Ver Demo](https://andrewortiz89.github.io/app-etiquetas-express/)**

## 📸 Screenshots

<div align="center">
  <img src="screenshots/home.png" alt="Home" width="45%">
  <img src="screenshots/dashboard.png" alt="Dashboard" width="45%">
</div>

<div align="center">
  <img src="screenshots/crear-etiqueta.png" alt="Crear Etiqueta" width="45%">
  <img src="screenshots/mobile.png" alt="Mobile" width="30%">
</div>

## ✨ Características

- 🎨 **Diseño Moderno** - UI/UX profesional con Material Design 3
- 🌙 **Tema Claro/Oscuro** - Cambia entre modos con persistencia
- 📱 **100% Responsive** - Adaptado para móvil, tablet y desktop
- 💾 **Persistencia Local** - Guarda tus datos localmente con SharedPreferences
- ⚡ **Animaciones Lottie** - Animaciones fluidas y atractivas
- 🎯 **CRUD Completo** - Crea, lee, actualiza y elimina etiquetas
- 🎨 **Personalización** - Múltiples colores y categorías
- 🔒 **Autenticación** - Sistema de login y registro (simulado)
- 📊 **Dashboard** - Estadísticas y gestión visual

## 🛠️ Tecnologías

- **Flutter 3.24** - Framework multiplataforma
- **Dart 3.5** - Lenguaje de programación
- **Provider** - Gestión de estado
- **SharedPreferences** - Almacenamiento local
- **Lottie** - Animaciones
- **Google Fonts** - Tipografía (Poppins)

## 📦 Estructura del Proyecto

```
lib/
├── main.dart                   # Punto de entrada
├── models/
│   └── etiqueta.dart          # Modelo de datos
├── providers/
│   ├── theme_provider.dart    # Gestión de tema
│   └── etiquetas_provider.dart # Gestión de etiquetas
├── screens/
│   ├── splash_screen.dart     # Pantalla de inicio
│   ├── home_screen.dart       # Landing page
│   ├── login_screen.dart      # Login
│   ├── registro_screen.dart   # Registro
│   ├── dashboard_screen.dart  # Dashboard principal
│   ├── crear_etiqueta_screen.dart  # Crear/editar
│   └── nosotros_screen.dart   # Sobre nosotros
└── widgets/
    └── app_drawer.dart        # Menú lateral
```

## 🚀 Instalación Local

### Requisitos Previos

- Flutter SDK (3.24+)
- Dart SDK (3.5+)
- Editor (VS Code, Android Studio, IntelliJ)

### Pasos

```bash
# 1. Clonar el repositorio
git clone https://github.com/andrewortiz89/app-etiquetas-express.git
cd etiquetas-express

# 2. Instalar dependencias
flutter pub get

# 3. Ejecutar en web
flutter run -d chrome

# 4. O en otro dispositivo
flutter devices
flutter run -d [device-id]
```

## 🏗️ Build para Producción

### Web
```bash
flutter build web --release
# Los archivos estarán en build/web/
```

### Android
```bash
flutter build apk --release
# El APK estará en build/app/outputs/flutter-apk/
```

### Windows
```bash
flutter build windows --release
```

## 🎨 Paleta de Colores

```dart
Primary:    #504EBD  // Morado principal
Secondary:  #6B5FDE  // Morado medio
Tertiary:   #8B7FE8  // Lavanda
Accent:     #4A9FF5  // Azul cielo
```

## 📱 Responsive Breakpoints

- **Móvil**: < 600px (1 columna)
- **Tablet**: 600px - 899px (2 columnas)
- **Desktop**: ≥ 900px (layout horizontal)

## 🤝 Contribuir

Las contribuciones son bienvenidas. Por favor:

1. Fork el proyecto
2. Crea una rama (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add: AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📄 Licencia

Este proyecto está bajo la Licencia MIT - ver el archivo [LICENSE](LICENSE) para más detalles.

## 👨‍💻 Autor

**Tu Nombre**

- GitHub: [@andrewortiz89](https://github.com/andrewortiz89)
- LinkedIn: [jeyson-andres-ortiz-mendoza](https://linkedin.com/in/jeyson-andres-ortiz-mendoza-soft-development/)
- Portfolio: [Portafolio Jeyson Ortiz](https://sage-aunt-9b2.notion.site/PORTAFOLIO-2b7bc3555e0a806d89d4f81e90ef95a2)

## 🙏 Agradecimientos

- [Flutter](https://flutter.dev/)
- [LottieFiles](https://lottiefiles.com/)
- [Google Fonts](https://fonts.google.com/)
- [Material Design](https://m3.material.io/)

---

⭐ Si te gustó este proyecto, dale una estrella en GitHub!
