// Ignoramos temporalmente el uso de miembros deprecados relacionados con
// RadioListTile (groupValue/onChanged) hasta migrar a RadioGroup.
// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

class ConfigPage extends StatefulWidget {
  const ConfigPage({super.key});

  @override
  State<ConfigPage> createState() => _ConfigPageState();
}

class _ConfigPageState extends State<ConfigPage> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;
  double _fontSize = 14;
  String _language = 'Español';

  @override
  Widget build(BuildContext context) {
    final baseTheme = Theme.of(context);

    // Si _darkModeEnabled está activo, usa colores oscuros, sino colores claros
    final localTheme = baseTheme.copyWith(
      colorScheme: baseTheme.colorScheme.copyWith(
        primary: const Color(0xFF2196F3),
        primaryContainer: _darkModeEnabled
            ? const Color(0xFF1565C0)
            : const Color(0xFFBBDEFB),
        secondary: const Color(0xFF03A9F4),
        secondaryContainer: _darkModeEnabled
            ? const Color(0xFF0277BD)
            : const Color(0xFFB3E5FC),
        surface: _darkModeEnabled
            ? const Color(0xFF1E1E1E)
            : baseTheme.colorScheme.surface,
        onSurface: _darkModeEnabled
            ? const Color(0xFFE1E1E1)
            : baseTheme.colorScheme.onSurface,
        onSurfaceVariant: _darkModeEnabled
            ? const Color(0xFFB0B0B0)
            : baseTheme.colorScheme.onSurfaceVariant,
      ),
      cardTheme: CardThemeData(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        color: _darkModeEnabled
            ? const Color(0xFF2C2C2C)
            : baseTheme.colorScheme.surface,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 2,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
    );

    return Theme(
      data: localTheme,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Configuración'),
          elevation: 2,
          backgroundColor: localTheme.colorScheme.primaryContainer,
          foregroundColor: localTheme.colorScheme.onPrimaryContainer,
        ),
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: _darkModeEnabled
                  ? [const Color(0x261565C0), const Color(0xFF1E1E1E)]
                  : [
                      localTheme.colorScheme.primaryContainer.withAlpha(
                        (0.2 * 255).round(),
                      ),
                      localTheme.colorScheme.surface,
                    ],
            ),
          ),
          child: ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: localTheme.colorScheme.primary,
                        child: Icon(
                          Icons.settings,
                          size: 50,
                          color: localTheme.colorScheme.onPrimary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Ajustes de la Aplicación',
                        style: localTheme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: localTheme.colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Personaliza tu experiencia',
                        style: localTheme.textTheme.bodyMedium?.copyWith(
                          color: localTheme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Sección de Notificaciones
              _buildSectionTitle(localTheme, 'Notificaciones'),
              Card(
                child: Column(
                  children: [
                    SwitchListTile(
                      title: const Text('Notificaciones Push'),
                      subtitle: const Text('Recibe alertas importantes'),
                      secondary: Icon(
                        Icons.notifications_outlined,
                        color: localTheme.colorScheme.primary,
                      ),
                      value: _notificationsEnabled,
                      onChanged: (value) {
                        setState(() {
                          _notificationsEnabled = value;
                        });
                      },
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: Icon(
                        Icons.email_outlined,
                        color: localTheme.colorScheme.primary,
                      ),
                      title: const Text('Notificaciones por Email'),
                      subtitle: const Text('Resumen semanal'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        _showInfoDialog(
                          context,
                          'Notificaciones por Email',
                          'Funcionalidad en desarrollo',
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Sección de Apariencia
              _buildSectionTitle(localTheme, 'Apariencia'),
              Card(
                child: Column(
                  children: [
                    SwitchListTile(
                      title: const Text('Modo Oscuro Local'),
                      subtitle: const Text('Solo en esta pantalla'),
                      secondary: Icon(
                        Icons.dark_mode_outlined,
                        color: localTheme.colorScheme.primary,
                      ),
                      value: _darkModeEnabled,
                      onChanged: (value) {
                        setState(() {
                          _darkModeEnabled = value;
                        });
                      },
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: Icon(
                        Icons.text_fields,
                        color: localTheme.colorScheme.primary,
                      ),
                      title: const Text('Tamaño de Fuente'),
                      subtitle: Text('${_fontSize.toInt()}px'),
                      trailing: SizedBox(
                        width: 150,
                        child: Slider(
                          value: _fontSize,
                          min: 12,
                          max: 20,
                          divisions: 8,
                          label: _fontSize.toInt().toString(),
                          onChanged: (value) {
                            setState(() {
                              _fontSize = value;
                            });
                          },
                        ),
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: Icon(
                        Icons.palette_outlined,
                        color: localTheme.colorScheme.primary,
                      ),
                      title: const Text('Tema de Colores'),
                      subtitle: const Text('Azul (Tema Local)'),
                      trailing: Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: localTheme.colorScheme.primary,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: localTheme.colorScheme.outline,
                            width: 2,
                          ),
                        ),
                      ),
                      onTap: () {
                        _showInfoDialog(
                          context,
                          'Tema Local',
                          'Esta página usa un tema personalizado diferente al tema global de la app mediante Theme.of(context).copyWith()',
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Sección de Idioma
              _buildSectionTitle(localTheme, 'Idioma y Región'),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(
                        Icons.language,
                        color: localTheme.colorScheme.primary,
                      ),
                      title: const Text('Idioma'),
                      subtitle: Text(_language),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        _showLanguageDialog(context);
                      },
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: Icon(
                        Icons.public,
                        color: localTheme.colorScheme.primary,
                      ),
                      title: const Text('Región'),
                      subtitle: const Text('México'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        _showInfoDialog(
                          context,
                          'Región',
                          'Funcionalidad en desarrollo',
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Sección de Cuenta
              _buildSectionTitle(localTheme, 'Cuenta'),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(
                        Icons.person_outlined,
                        color: localTheme.colorScheme.primary,
                      ),
                      title: const Text('Perfil'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        _showInfoDialog(
                          context,
                          'Perfil',
                          'Funcionalidad en desarrollo',
                        );
                      },
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: Icon(
                        Icons.security_outlined,
                        color: localTheme.colorScheme.primary,
                      ),
                      title: const Text('Privacidad y Seguridad'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        _showInfoDialog(
                          context,
                          'Privacidad',
                          'Funcionalidad en desarrollo',
                        );
                      },
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: Icon(
                        Icons.help_outline,
                        color: localTheme.colorScheme.primary,
                      ),
                      title: const Text('Ayuda y Soporte'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        _showInfoDialog(
                          context,
                          'Ayuda',
                          'Funcionalidad en desarrollo',
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Botón de cerrar sesión
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: ElevatedButton.icon(
                  onPressed: () {
                    _showLogoutDialog(context);
                  },
                  icon: const Icon(Icons.logout),
                  label: const Text('Cerrar Sesión'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: localTheme.colorScheme.error,
                    foregroundColor: localTheme.colorScheme.onError,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Información de versión
              Center(
                child: Text(
                  'Versión 1.0.0',
                  style: localTheme.textTheme.bodySmall?.copyWith(
                    color: localTheme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(ThemeData theme, String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, bottom: 8),
      child: Text(
        title,
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }

  void _showInfoDialog(BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Entendido'),
          ),
        ],
      ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Seleccionar Idioma'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // RadioListTile usa propiedades marcadas como deprecated (groupValue/onChanged)
            // hasta migrar a RadioGroup usamos un ignore localizado.
            RadioListTile<String>(
              title: const Text('Español'),
              value: 'Español',
              groupValue: _language,
              onChanged: (value) {
                setState(() {
                  _language = value!;
                });
                Navigator.pop(context);
              },
            ),
            RadioListTile<String>(
              title: const Text('English'),
              value: 'English',
              groupValue: _language,
              onChanged: (value) {
                setState(() {
                  _language = value!;
                });
                Navigator.pop(context);
              },
            ),
            RadioListTile<String>(
              title: const Text('Français'),
              value: 'Français',
              groupValue: _language,
              onChanged: (value) {
                setState(() {
                  _language = value!;
                });
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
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
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            child: const Text('Cerrar Sesión'),
          ),
        ],
      ),
    );
  }
}
