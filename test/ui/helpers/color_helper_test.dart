import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:accenture_mobile_challenge/ui/helpers/color_helper.dart';
import 'package:accenture_mobile_challenge/ui/design_system/tokens/app_colors.dart';

void main() {
  group('ColorHelper', () {
    group('fromHex', () {
      test('parses 6-char hex with leading #', () {
        final color = ColorHelper.fromHex('#FF6B6B');
        expect(color, const Color(0xFFFF6B6B));
      });

      test('parses 6-char hex without leading #', () {
        final color = ColorHelper.fromHex('FF6B6B');
        expect(color, const Color(0xFFFF6B6B));
      });

      test('parses black', () {
        expect(ColorHelper.fromHex('#000000'), const Color(0xFF000000));
      });

      test('parses white', () {
        expect(ColorHelper.fromHex('#FFFFFF'), const Color(0xFFFFFFFF));
      });

      test('parses lowercase hex', () {
        final color = ColorHelper.fromHex('#ff6b6b');
        expect(color, const Color(0xFFFF6B6B));
      });

      test('parses 8-char AARRGGBB hex', () {
        final color = ColorHelper.fromHex('80FF6B6B');
        expect(color, const Color(0x80FF6B6B));
      });
    });

    group('toHex', () {
      test('converts fully opaque color to 6-char RGB hex', () {
        const color = Color(0xFFFF6B6B);
        expect(ColorHelper.toHex(color), '#FF6B6B');
      });

      test('converts brand color correctly', () {
        const color = Color(0xFF3B5BDB);
        expect(ColorHelper.toHex(color), '#3B5BDB');
      });

      test('converts black', () {
        expect(ColorHelper.toHex(const Color(0xFF000000)), '#000000');
      });

      test('converts white', () {
        expect(ColorHelper.toHex(const Color(0xFFFFFFFF)), '#FFFFFF');
      });

      test('output starts with #', () {
        expect(ColorHelper.toHex(const Color(0xFF3B5BDB)), startsWith('#'));
      });

      test('output is uppercase', () {
        final hex = ColorHelper.toHex(const Color(0xFF3B5BDB));
        expect(hex, hex.toUpperCase());
      });
    });

    group('fromHex / toHex roundtrip', () {
      test('6-char hex survives roundtrip', () {
        const hex = '#3B5BDB';
        expect(ColorHelper.toHex(ColorHelper.fromHex(hex)), hex);
      });

      test('color survives roundtrip', () {
        const color = Color(0xFFFF9F43);
        expect(ColorHelper.fromHex(ColorHelper.toHex(color)), color);
      });

      test('all category presets survive roundtrip', () {
        for (final preset in AppColors.categoryPresets) {
          final hex = ColorHelper.toHex(preset);
          expect(ColorHelper.fromHex(hex), preset);
        }
      });
    });

    group('presetAt', () {
      test('returns first preset at index 0', () {
        expect(ColorHelper.presetAt(0), AppColors.categoryPresets[0]);
      });

      test('returns last preset at index length-1', () {
        final last = AppColors.categoryPresets.length - 1;
        expect(ColorHelper.presetAt(last), AppColors.categoryPresets[last]);
      });

      test('wraps around when index >= preset count', () {
        final length = AppColors.categoryPresets.length;
        expect(ColorHelper.presetAt(length), AppColors.categoryPresets[0]);
        expect(ColorHelper.presetAt(length + 1), AppColors.categoryPresets[1]);
      });

      test('all 8 preset indices return distinct colors', () {
        final colors = List.generate(8, ColorHelper.presetAt);
        expect(colors.toSet().length, 8);
      });
    });
  });
}
