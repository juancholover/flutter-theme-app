# Flutter Theme App 🎨

Aplicación Flutter profesional que demuestra el uso de temas personalizados con modo claro y oscuro, implementando las mejores prácticas de arquitectura y diseño.

## 📋 Características

- ✅ **Modo Claro y Oscuro**: Cambio dinámico entre temas con persistencia de preferencias
- ✅ **Tema Global**: Definido en `app_theme.dart` usando `ThemeData`
- ✅ **Tema Local**: Implementado en `ConfigPage` usando `Theme.of(context).copyWith()`
- ✅ **ThemeExtension**: Extensión personalizada para propiedades adicionales del tema
- ✅ **Material Design 3**: Uso de los últimos estándares de diseño de Flutter
- ✅ **State Management**: Gestión de estado con Provider
- ✅ **Persistencia**: Almacenamiento de preferencias con SharedPreferences
- ✅ **Arquitectura Limpia**: Código modular y bien organizado

## 🏗️ Arquitectura del Proyecto

```
lib/
├── core/
│   ├── constants/
│   │   └── app_colors.dart          # Definición de colores
│   └── theme/
│       ├── app_theme.dart            # Tema global (ThemeData)
│       └── theme_extension.dart      # ThemeExtension personalizada
├── providers/
│   └── theme_provider.dart           # Provider para gestión de tema
├── presentation/
│   ├── pages/
│   │   ├── home_page.dart            # Página de Login
│   │   ├── register_page.dart        # Página de Registro
│   │   └── config_page.dart          # Página de Configuración (tema local)
│   └── widgets/
└── main.dart                         # Punto de entrada
```

## 🎨 Implementación de Temas

### Tema Global (app_theme.dart)

El tema global se define usando `ThemeData` y contiene:
- Color schemes para modo claro y oscuro
- Configuración de tipografía personalizada
- Estilos de botones, inputs y cards
- Temas de componentes específicos

```dart
ThemeData.light(
  colorScheme: ColorScheme.light(...),
  textTheme: _buildTextTheme(...),
  // ... más configuraciones
)
```

### Tema Local (config_page.dart)

La página de configuración usa un tema local diferente mediante `Theme.of(context).copyWith()`:

```dart
final localTheme = Theme.of(context).copyWith(
  colorScheme: baseTheme.colorScheme.copyWith(
    primary: Color(0xFF2196F3), // Azul personalizado
    // ... más personalizaciones
  ),
);
```

### ThemeExtension Personalizada

Se implementa `ThemeExtension` para agregar propiedades personalizadas:

```dart
class CustomThemeExtension extends ThemeExtension<CustomThemeExtension> {
  final Color? cardHighlightColor;
  final Color? successColor;
  final Gradient? backgroundGradient;
  // ... más propiedades
}
```

## 🚀 Instalación y Ejecución

### Prerrequisitos

- Flutter SDK (3.9.2 o superior)
- Dart SDK
- IDE (VS Code, Android Studio, etc.)

### Pasos

1. **Clonar el repositorio**
   ```bash
   git clone https://github.com/tu-usuario/flutter-theme-app.git
   cd flutter-theme-app
   ```

2. **Instalar dependencias**
   ```bash
   flutter pub get
   ```

3. **Ejecutar la aplicación**
   ```bash
   flutter run
   ```

## 📦 Dependencias

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.1              # Gestión de estado
  shared_preferences: ^2.2.2     # Persistencia de datos
  cupertino_icons: ^1.0.8        # Iconos iOS
```

## 📱 Funcionalidades de la App

### Pantalla de Login (HomePage)
- Formulario de inicio de sesión
- Switch para cambiar entre tema claro y oscuro
- Validación de campos
- Navegación a registro y configuración

### Pantalla de Registro (RegisterPage)
- Formulario de registro completo
- Validación de contraseñas
- Checkbox de términos y condiciones
- Navegación de regreso al login

### Pantalla de Configuración (ConfigPage)
- **Tema local personalizado** (diferente al tema global)
- Configuración de notificaciones
- Ajustes de apariencia (modo oscuro local, tamaño de fuente)
- Configuración de idioma
- Gestión de cuenta

## 🎯 Características Técnicas

### 1. Gestión de Estado con Provider

```dart
ChangeNotifierProvider(
  create: (_) => ThemeProvider(),
  child: const MyApp(),
)
```

### 2. Persistencia de Tema

El tema seleccionado se guarda automáticamente en SharedPreferences:

```dart
Future<void> _saveThemeMode() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setInt(_themeModeKey, _themeMode.index);
}
```

### 3. Material Design 3

Uso de `useMaterial3: true` y componentes modernos:
- ColorScheme completo
- Elevación actualizada
- Formas redondeadas
- Estados de componentes

## 📸 Diferencias entre Temas

### Tema Claro
- Fondo: Blanco/Crema (#FFFBFE)
- Primario: Púrpura (#6750A4)
- Cards: Elevación sutil con sombras claras
- Texto: Oscuro sobre fondo claro

### Tema Oscuro
- Fondo: Negro/Gris oscuro (#1C1B1F)
- Primario: Púrpura claro (#D0BCFF)
- Cards: Elevación con contraste mejorado
- Texto: Claro sobre fondo oscuro

### Tema Local (ConfigPage)
- Primario: Azul (#2196F3)
- Cards: Bordes más redondeados (20px)
- Gradiente: Azul claro en el fondo
- Colores únicos solo en esta pantalla

## 🛠️ Buenas Prácticas Implementadas

1. **Separación de Responsabilidades**: Core, Providers, Presentation
2. **Código Limpio**: Nombres descriptivos, comentarios útiles
3. **Reutilización**: Componentes y estilos compartidos
4. **Mantenibilidad**: Arquitectura escalable
5. **Documentación**: Comentarios en código y README completo
6. **Material Design**: Cumplimiento de guías de diseño
7. **Accesibilidad**: Contraste adecuado y tamaños de fuente
8. **Performance**: Uso eficiente de widgets y estado

## 📝 Notas Técnicas

### ThemeExtension
`ThemeExtension` permite extender el sistema de temas de Flutter con propiedades personalizadas que no están disponibles por defecto. Es útil para:
- Colores específicos de la marca
- Gradientes personalizados
- Espaciados especiales
- Cualquier propiedad de diseño personalizada

### copyWith vs ThemeData
- `ThemeData`: Define un tema completo desde cero
- `copyWith()`: Modifica solo partes específicas de un tema existente

## 🤝 Contribuciones

Las contribuciones son bienvenidas. Por favor:
1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📄 Licencia

Este proyecto está bajo la Licencia MIT - ver el archivo LICENSE para más detalles.

## 👨‍💻 Autor

Desarrollado como proyecto educativo para demostrar el manejo profesional de temas en Flutter.

## 🔗 Enlaces Útiles

- [Flutter Documentation](https://docs.flutter.dev/)
- [Material Design 3](https://m3.material.io/)
- [Provider Package](https://pub.dev/packages/provider)
- [ThemeExtension](https://api.flutter.dev/flutter/material/ThemeExtension-class.html)

---

⭐ Si este proyecto te fue útil, no olvides darle una estrella!

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
