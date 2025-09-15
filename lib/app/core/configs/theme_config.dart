import 'package:flutter/material.dart';

import '../themes/color_theme.dart';
import '../themes/typography_theme.dart';

class ThemeConfig {
  ThemeConfig(this.context);
  final BuildContext context;

  ThemeData get lightTheme => ThemeData(
    brightness: Brightness.light,
    primaryColor: ColorsTheme.primary,
    scaffoldBackgroundColor: ColorsTheme.primaryBackground,
    fontFamily: TypographyTheme.primaryFont,
    disabledColor: ColorsTheme.disabled,
    dividerColor: ColorsTheme.border,
    unselectedWidgetColor: ColorsTheme.disabled,
    buttonTheme: const ButtonThemeData(buttonColor: ColorsTheme.primary),
    splashColor: ColorsTheme.primaryBackground,
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
    checkboxTheme: CheckboxThemeData(
      side: const BorderSide(color: ColorsTheme.primaryIcon, width: 2),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      splashRadius: 20,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    ),
    expansionTileTheme: const ExpansionTileThemeData(
      backgroundColor: ColorsTheme.primaryBackground,
      collapsedBackgroundColor: ColorsTheme.primaryBackground,
      iconColor: ColorsTheme.primaryText,
      collapsedIconColor: ColorsTheme.primaryText,
      textColor: ColorsTheme.primaryText,
      childrenPadding: EdgeInsets.only(left: 15, right: 15, bottom: 20),
      tilePadding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    ),
    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: ColorsTheme.primaryIcon,
      secondary: ColorsTheme.secondary,
      surface: ColorsTheme.cardBackground,
      error: ColorsTheme.error,
      onPrimary: ColorsTheme.primaryBackground,
      onSecondary: ColorsTheme.primaryBackground,
      onSurface: ColorsTheme.primaryText,
      onError: ColorsTheme.error,
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: ColorsTheme.primaryIcon,
    ),
    datePickerTheme: const DatePickerThemeData(
      backgroundColor: ColorsTheme.homeBackground,
      headerForegroundColor: ColorsTheme.primaryText,
      rangePickerHeaderBackgroundColor: ColorsTheme.primaryIcon,
      rangePickerHeaderForegroundColor: ColorsTheme.primaryText,
      rangeSelectionBackgroundColor: ColorsTheme.secondary,
      dayStyle: TextStyle(color: ColorsTheme.primaryText),
    ),
    primaryTextTheme: const TextTheme(
      bodyLarge: TextStyle(color: ColorsTheme.primaryText),
    ),
  );

  ThemeData get darkTheme => ThemeData(
    brightness: Brightness.dark,
    primaryColor: ColorsTheme.primaryIcon,
    scaffoldBackgroundColor: ColorsTheme.primaryBackground,
    fontFamily: TypographyTheme.primaryFont,
    disabledColor: ColorsTheme.disabled,
    dividerColor: ColorsTheme.border,
    unselectedWidgetColor: ColorsTheme.disabled,
    buttonTheme: const ButtonThemeData(buttonColor: ColorsTheme.secondary),
    splashColor: ColorsTheme.primaryBackground,
    checkboxTheme: CheckboxThemeData(
      side: const BorderSide(color: ColorsTheme.primaryIcon, width: 2),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      splashRadius: 20,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    ),

    expansionTileTheme: const ExpansionTileThemeData(
      backgroundColor: ColorsTheme.primaryBackground,
      collapsedBackgroundColor: ColorsTheme.primaryBackground,
      iconColor: ColorsTheme.primaryText,
      collapsedIconColor: ColorsTheme.primaryText,
      textColor: ColorsTheme.primaryText,
      childrenPadding: EdgeInsets.only(left: 15, right: 15, bottom: 20),
      tilePadding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    ),
    colorScheme: const ColorScheme(
      brightness: Brightness.dark,
      primary: ColorsTheme.primaryIcon,
      secondary: ColorsTheme.secondary,
      surface: ColorsTheme.cardBackground,
      error: ColorsTheme.error,
      onPrimary: ColorsTheme.primaryText,
      onSecondary: ColorsTheme.primaryText,
      onSurface: ColorsTheme.primaryText,
      onError: ColorsTheme.error,
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: ColorsTheme.primaryIcon,
    ),
    datePickerTheme: const DatePickerThemeData(
      backgroundColor: ColorsTheme.homeBackground,
      headerForegroundColor: ColorsTheme.primaryText,
      rangePickerHeaderBackgroundColor: ColorsTheme.primaryIcon,
      rangePickerHeaderForegroundColor: ColorsTheme.primaryText,
      rangeSelectionBackgroundColor: ColorsTheme.secondary,
      dayStyle: TextStyle(color: ColorsTheme.primaryText),
    ),
    primaryTextTheme: const TextTheme(
      bodyLarge: TextStyle(color: ColorsTheme.primaryText),
    ),
  );
}

extension CustomColors on ColorScheme {
  Color get primaryText => brightness == Brightness.light
      ? ColorsTheme.primaryText
      : ColorsTheme.primaryText;
  Color get secondaryText => brightness == Brightness.light
      ? ColorsTheme.secondaryText
      : ColorsTheme.secondaryText;
  Color get primaryIconColor => brightness == Brightness.light
      ? ColorsTheme.primaryIcon
      : ColorsTheme.primaryIcon;
  Color get homeBackground => brightness == Brightness.light
      ? ColorsTheme.homeBackground
      : ColorsTheme.homeBackground;
  Color get hintText => brightness == Brightness.light
      ? ColorsTheme.hintText
      : ColorsTheme.hintText;
  Color get switchRadiusDisabled => brightness == Brightness.light
      ? ColorsTheme.hintText
      : ColorsTheme.hintText;
  Color get success => brightness == Brightness.light
      ? ColorsTheme.success
      : ColorsTheme.success;
  Color get secondaryBorder => brightness == Brightness.light
      ? ColorsTheme.borderSecondary
      : ColorsTheme.borderSecondary;
  Color get secondaryIcon => brightness == Brightness.light
      ? ColorsTheme.secondaryIcon
      : ColorsTheme.secondaryIcon;
  Color get orangeBorder => brightness == Brightness.light
      ? ColorsTheme.secondary
      : ColorsTheme.secondary;
  Color get secondaryHintText => brightness == Brightness.light
      ? ColorsTheme.secondaryHintText
      : ColorsTheme.secondaryHintText;
  Color get cardBackground => brightness == Brightness.light
      ? ColorsTheme.cardBackground
      : ColorsTheme.cardBackground;
  Color get transparentColor => Colors.transparent;
}
