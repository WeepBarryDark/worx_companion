// context_extensions.dart
import 'package:flutter/material.dart';
import 'breakpoints.dart';

extension ContextScreenSize on BuildContext {
  double get width => MediaQuery.of(this).size.width;
  double get height => MediaQuery.of(this).size.height;

  bool get isSmall => width < AppBreakpoints.md;
  bool get isMedium => width >= AppBreakpoints.md && width < AppBreakpoints.lg;
  bool get isLarge => width >= AppBreakpoints.lg;
  bool get isXLarge => width >= AppBreakpoints.xl;
}

//context_extensions.dart
//context.isLarge