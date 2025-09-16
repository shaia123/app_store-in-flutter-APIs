import 'package:complete_advanced_flutter/presentation/resources/color_manager.dart';
import 'package:complete_advanced_flutter/presentation/resources/font_manager.dart';
import 'package:complete_advanced_flutter/presentation/resources/styles_manager.dart';
import 'package:complete_advanced_flutter/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';

ThemeData getApplicationTheme() {
  return ThemeData(
    // mian colors of the app
    primaryColor: ColorManager.primary,
    primaryColorLight: ColorManager.primaryOpacity70,
    primaryColorDark: ColorManager.darkPrimary,
    disabledColor: ColorManager.grey1,
    // ripple color
    splashColor: ColorManager.primaryOpacity70,
    // accentColor: ColorManager.grey,// change hintColor
    hintColor: ColorManager.grey,
    // card view theme
    cardTheme: CardThemeData(
      color: ColorManager.white,
      shadowColor: ColorManager.grey,
      elevation: AppSize.s4,
    ),
    // AppBar Theme
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: ColorManager.primary,
      elevation: AppSize.s4,
      shadowColor: ColorManager.primaryOpacity70,
      titleTextStyle:
          getRegularStyle(color: ColorManager.white, fontSize: FontSize.s16),
    ),
    //button theme
    buttonTheme: ButtonThemeData(
      shape: const StadiumBorder(),
      disabledColor: ColorManager.grey1,
      buttonColor: ColorManager.primary,
      splashColor: ColorManager.primaryOpacity70,
    ),
    //elevated button theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        textStyle: getRegularStyle(color: ColorManager.white),
        backgroundColor: ColorManager.primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSize.s12),
        ),
      ),
    ),

    // text theme
    textTheme: TextTheme(
      displayLarge: getRegularStyle(
          color: ColorManager.darkGrey,
          fontSize: FontSize.s16), // change here headline1: abuot displayLarge:
      displayMedium:
          getRegularStyle(color: ColorManager.white, fontSize: FontSize.s16), // change here headline2: abuot displayLarge:
      displaySmall:
          getBoldStyle(color: ColorManager.primary, fontSize: FontSize.s16), // change here headline3: abuot displayLarge:
      headlineMedium:
          getRegularStyle(color: ColorManager.primary, fontSize: FontSize.s14), // change here headline3: abuot displayLarge:
      titleMedium: getRegularStyle(
          color: ColorManager.lightGrey,
          fontSize: FontSize.s14), // change here subtitle1: abuot titleMedium:
      titleSmall: getRegularStyle(
          color: ColorManager.primary,
          fontSize: FontSize.s14), // change here subtitle2: abuot titleSmall:
      bodyMedium: getMediumStyle(color: ColorManager.lightGrey),
      bodySmall: getRegularStyle(
          color: ColorManager.grey1), // change here caption: abuot bodySmall:
      bodyLarge: getRegularStyle(
          color: ColorManager.grey), // change here bodyText1: abuot bodyLarge:
    ),
    // input decoration theme
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.all(AppPadding.p8),
      // hint Style
      hintStyle: getRegularStyle(color: ColorManager.grey1),
      // label style
      labelStyle: getMediumStyle(color: ColorManager.darkGrey),
      // error style
      errorStyle: getRegularStyle(color: ColorManager.error),
      // enabled border style
      disabledBorder: OutlineInputBorder(
        // change here enableBorder: abuot disabledBorder:
        borderSide: BorderSide(
          color: ColorManager.grey,
          width: AppSize.s1_5,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(AppSize.s8)),
      ),
      // focused border style
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: ColorManager.primary,
          width: AppSize.s1_5,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(AppSize.s8)),
      ),
      // error border style
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: ColorManager.error,
          width: AppSize.s1_5,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(AppSize.s8)),
      ),
      // focused error border style
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: ColorManager.primary,
          width: AppSize.s1_5,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(AppSize.s8)),
      ),
    ),
  );
}
