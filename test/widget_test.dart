import 'package:borhan_portfolio/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  for (final width in [390.0, 860.0, 1440.0]) {
    testWidgets('renders at ${width.toInt()}px without layout errors',
        (tester) async {
      tester.view.physicalSize = Size(width, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const PortfolioApp());
      await tester.pump(const Duration(seconds: 2));

      expect(find.textContaining('Index of work'), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  }
}
