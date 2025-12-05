import 'package:flutter/material.dart';
import 'package:t_store/utils/theme/custom_themes/text_theme.dart';
import 'package:t_store/utils/theme/custom_themes/elevated_button_theme.dart';
import 'package:t_store/utils/theme/custom_themes/appbar_theme.dart';
import 'package:t_store/utils/theme/custom_themes/bottom_sheet_theme.dart';
import 'package:t_store/utils/theme/custom_themes/checkbox_theme.dart';
import 'package:t_store/utils/theme/custom_themes/text_field_theme.dart';
import 'package:t_store/utils/theme/custom_themes/text_theme.dart';
import 'package:t_store/utils/theme/custom_themes/outlined_button_theme.dart';


class TAppTheme {
  TAppTheme._();
static ThemeData lightTheme = ThemeData(
   useMaterial3: true,
   fontFamily: 'NOKIA',
   brightness: Brightness.light,
   primaryColor: Colors.blue,
   scaffoldBackgroundColor: Colors.white,
   textTheme: TTextTheme.lightTextTheme,
   elevatedButtonTheme: TElevatedButtonTheme.lightElevatedButtonTheme,
   appBarTheme: TAppBarTheme.lightAppBarTheme,
   bottomSheetTheme: TBottomSheetTheme.lightBottomSheetTheme,
   checkboxTheme: TCheckboxTheme.lightCheckboxTheme,
   outlinedButtonTheme: TOutlinedButtonTheme.lightOutlinedButtonTheme,
   inputDecorationTheme: TTextFieldTheme.lightInputDecorationTheme,
   
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
   fontFamily: 'NOKIA',
   brightness: Brightness.light,
   primaryColor: Colors.blue,
   scaffoldBackgroundColor: Colors.black,
   textTheme: TTextTheme.darkTextTheme,
   elevatedButtonTheme: TElevatedButtonTheme.darkElevatedButtonTheme,
    appBarTheme: TAppBarTheme.darkAppBarTheme,  
    bottomSheetTheme: TBottomSheetTheme.darkBottomSheetTheme,
    checkboxTheme: TCheckboxTheme.darkCheckboxTheme,
    outlinedButtonTheme: TOutlinedButtonTheme.darkOutlinedButtonTheme,
    inputDecorationTheme: TTextFieldTheme.darkInputDecorationTheme,
    
  );
}
