import 'package:flutter/material.dart';

class TBottomSheetTheme {
  TBottomSheetTheme._();

  static final lightBottomSheetTheme = BottomSheetThemeData(
    showDragHandle: true,
    backgroundColor: Colors.white,
    modalBackgroundColor: Colors.white,
    constraints: const BoxConstraints(minWidth: double.infinity),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(16),
      ),
    ),
    modalElevation: 4,
    clipBehavior: Clip.antiAlias,
    surfaceTintColor: Colors.transparent,
    dragHandleColor: Colors.grey.shade400,
    dragHandleSize: const Size(40, 4),
  );

  static final darkBottomSheetTheme = BottomSheetThemeData(
    showDragHandle: true,
    backgroundColor: Colors.grey.shade900,
    modalBackgroundColor: Colors.grey.shade900,
    constraints: const BoxConstraints(minWidth: double.infinity),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(16),
      ),
    ),
    modalElevation: 4,
    clipBehavior: Clip.antiAlias,
    surfaceTintColor: Colors.transparent,
    dragHandleColor: Colors.grey.shade600,
    dragHandleSize: const Size(40, 4),
  );
}