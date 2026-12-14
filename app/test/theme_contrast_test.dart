import 'dart:math' as math;

import 'package:dead_drop/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// WCAG 2.1 contrast ratio between two opaque colours.
double contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
}

const _aaBodyText = 4.5;

void main() {
  final theme = deadDropTheme();
  const surfaces = {
    'bg-surface': DeadDropColors.bgSurface,
    'bg-elevated': DeadDropColors.bgElevated,
  };

  test('the contrast formula matches published WCAG values', () {
    expect(contrast(Colors.black, Colors.white), closeTo(21.0, 0.01));
    expect(contrast(const Color(0xFF777777), Colors.white), closeTo(4.48, 0.01));
  });

  test('a filled button label meets AA on its own background', () {
    final style = theme.filledButtonTheme.style!;
    final bg = style.backgroundColor!.resolve({})!;
    final fg = style.foregroundColor!.resolve({})!;
    expect(contrast(fg, bg), greaterThanOrEqualTo(_aaBodyText),
        reason: 'white on $bg');
  });

  test('a text button label meets AA on every surface it sits on', () {
    final fg = theme.textButtonTheme.style!.foregroundColor!.resolve({})!;
    surfaces.forEach((name, bg) {
      expect(contrast(fg, bg), greaterThanOrEqualTo(_aaBodyText),
          reason: '$fg on $name');
    });
  });

  test('a selected segment label meets AA', () {
    final style = theme.segmentedButtonTheme.style!;
    const selected = {WidgetState.selected};
    final bg = style.backgroundColor!.resolve(selected)!;
    final fg = style.foregroundColor!.resolve(selected)!;
    expect(contrast(fg, bg), greaterThanOrEqualTo(_aaBodyText));
  });

  test('the text accent meets AA on every surface', () {
    surfaces.forEach((name, bg) {
      expect(contrast(DeadDropColors.accentText, bg),
          greaterThanOrEqualTo(_aaBodyText),
          reason: 'accentText on $name');
    });
  });
}
