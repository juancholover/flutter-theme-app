import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Provider que gestiona el estado del tema de la aplicación
/// Permite cambiar entre modo claro y oscuro y persiste la preferencia del usuario
class ThemeProvider with ChangeNotifier {
  /// Clave para almacenar la preferencia en SharedPreferences
  static const String _themeModeKey = 'theme_mode';
  
  /// Modo de tema actual
  ThemeMode _themeMode = ThemeMode.system;

  /// Getter para obtener el modo de tema actual
  ThemeMode get themeMode => _themeMode;

  /// Verifica si el tema oscuro está activo
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  /// Constructor que inicializa el tema desde las preferencias guardadas
  ThemeProvider() {
    _loadThemeMode();
  }

  /// Carga el modo de tema guardado en SharedPreferences
  Future<void> _loadThemeMode() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedThemeIndex = prefs.getInt(_themeModeKey);
      
      if (savedThemeIndex != null) {
        _themeMode = ThemeMode.values[savedThemeIndex];
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error al cargar el tema: $e');
    }
  }

  /// Guarda el modo de tema en SharedPreferences
  Future<void> _saveThemeMode() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_themeModeKey, _themeMode.index);
    } catch (e) {
      debugPrint('Error al guardar el tema: $e');
    }
  }

  /// Cambia el modo de tema
  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode != mode) {
      _themeMode = mode;
      notifyListeners();
      await _saveThemeMode();
    }
  }

  /// Alterna entre modo claro y oscuro
  Future<void> toggleTheme() async {
    if (_themeMode == ThemeMode.dark) {
      await setThemeMode(ThemeMode.light);
    } else {
      await setThemeMode(ThemeMode.dark);
    }
  }
}
