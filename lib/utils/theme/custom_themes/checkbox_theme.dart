import 'package:flutter/material.dart';

class TCheckboxTheme {
  TCheckboxTheme._();

  static final lightCheckboxTheme = CheckboxThemeData(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(4),
    ),
    checkColor: WidgetStateProperty.all(Colors.white),
    fillColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return Colors.blue;
      }
      return Colors.transparent;
    }),
    overlayColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.hovered)) {
        return Colors.blue.withOpacity(0.04);
      }
      if (states.contains(WidgetState.focused)) {
        return Colors.blue.withOpacity(0.12);
      }
      return Colors.transparent;
    }),
    side: WidgetStateBorderSide.resolveWith(
      (states) => BorderSide(
        width: 2,
        color: states.contains(WidgetState.selected)
            ? Colors.blue
            : Colors.grey.shade600,
      ),
    ),
    splashRadius: 16,
    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    visualDensity: VisualDensity.standard,
  );

  static final darkCheckboxTheme = CheckboxThemeData(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(4),
    ),
    checkColor: WidgetStateProperty.all(Colors.white),
    fillColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return Colors.blueAccent;
      }
      return Colors.transparent;
    }),
    overlayColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.hovered)) {
        return Colors.blueAccent.withOpacity(0.04);
      }
      if (states.contains(WidgetState.focused)) {
        return Colors.blueAccent.withOpacity(0.12);
      }
      return Colors.transparent;
    }),
    side: WidgetStateBorderSide.resolveWith(
      (states) => BorderSide(
        width: 2,
        color: states.contains(WidgetState.selected)
            ? Colors.blueAccent
            : Colors.grey.shade400,
      ),
    ),
    splashRadius: 16,
    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    visualDensity: VisualDensity.standard,
  );
}