import 'package:flutter/material.dart';

/// Extensión de tema personalizada que permite agregar propiedades adicionales
/// al tema de Flutter que no están disponibles por defecto.
/// 
/// Esta clase extiende ThemeExtension para crear propiedades de tema personalizadas
/// que pueden cambiar entre modo claro y oscuro.
@immutable
class CustomThemeExtension extends ThemeExtension<CustomThemeExtension> {
  /// Color para tarjetas destacadas
  final Color? cardHighlightColor;
  
  /// Color para badges o insignias
  final Color? badgeColor;
  
  /// Color para elementos de éxito
  final Color? successColor;
  
  /// Color para elementos de advertencia
  final Color? warningColor;
  
  /// Color para elementos informativos
  final Color? infoColor;
  
  /// Gradiente para fondos especiales
  final Gradient? backgroundGradient;

  const CustomThemeExtension({
    this.cardHighlightColor,
    this.badgeColor,
    this.successColor,
    this.warningColor,
    this.infoColor,
    this.backgroundGradient,
  });

  /// Crea una copia del tema con los valores especificados
  @override
  CustomThemeExtension copyWith({
    Color? cardHighlightColor,
    Color? badgeColor,
    Color? successColor,
    Color? warningColor,
    Color? infoColor,
    Gradient? backgroundGradient,
  }) {
    return CustomThemeExtension(
      cardHighlightColor: cardHighlightColor ?? this.cardHighlightColor,
      badgeColor: badgeColor ?? this.badgeColor,
      successColor: successColor ?? this.successColor,
      warningColor: warningColor ?? this.warningColor,
      infoColor: infoColor ?? this.infoColor,
      backgroundGradient: backgroundGradient ?? this.backgroundGradient,
    );
  }

  /// Interpola entre dos temas personalizados
  /// Se utiliza cuando se anima la transición entre temas
  @override
  CustomThemeExtension lerp(
    covariant ThemeExtension<CustomThemeExtension>? other,
    double t,
  ) {
    if (other is! CustomThemeExtension) {
      return this;
    }
    return CustomThemeExtension(
      cardHighlightColor: Color.lerp(cardHighlightColor, other.cardHighlightColor, t),
      badgeColor: Color.lerp(badgeColor, other.badgeColor, t),
      successColor: Color.lerp(successColor, other.successColor, t),
      warningColor: Color.lerp(warningColor, other.warningColor, t),
      infoColor: Color.lerp(infoColor, other.infoColor, t),
      backgroundGradient: Gradient.lerp(backgroundGradient, other.backgroundGradient, t),
    );
  }

  /// Tema personalizado para modo claro
  static const CustomThemeExtension light = CustomThemeExtension(
    cardHighlightColor: Color(0xFFF3E5F5),
    badgeColor: Color(0xFFE91E63),
    successColor: Color(0xFF4CAF50),
    warningColor: Color(0xFFFF9800),
    infoColor: Color(0xFF2196F3),
    backgroundGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFFFFFBFE), Color(0xFFF3E5F5)],
    ),
  );

  /// Tema personalizado para modo oscuro
  static const CustomThemeExtension dark = CustomThemeExtension(
    cardHighlightColor: Color(0xFF4A148C),
    badgeColor: Color(0xFFE91E63),
    successColor: Color(0xFF66BB6A),
    warningColor: Color(0xFFFFA726),
    infoColor: Color(0xFF42A5F5),
    backgroundGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF1C1B1F), Color(0xFF2E1B3B)],
    ),
  );
}

/// Extensión de ayuda para acceder fácilmente a CustomThemeExtension
extension CustomThemeExtensionGetter on BuildContext {
  CustomThemeExtension? get customTheme =>
      Theme.of(this).extension<CustomThemeExtension>();
}
