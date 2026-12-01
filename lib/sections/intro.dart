import 'package:flutter/material.dart';

import '../data.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/portrait.dart';

/// Opening block: statement and portrait side by side, then the facts strip.
class Intro extends StatelessWidget {
  const Intro({super.key, required this.onSeeWork});

  final VoidCallback onSeeWork;

  @override
  Widget build(BuildContext context) {
    final compact = isCompact(context);

    return LayoutBuilder(builder: (context, constraints) {
      final split = constraints.maxWidth >= 700;
      final size = compact ? 38.0 : (constraints.maxWidth >= 860 ? 62.0 : 52.0);

      final kicker = Row(
        children: [
          Text('PORTFOLIO', style: Txt.mono(color: Palette.ink)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Container(width: 24, height: 1, color: Palette.signal),
          ),
          Text('EDITION 2026', style: Txt.mono()),
        ],
      );

      final headline = Text.rich(
        TextSpan(
          style: Txt.display(size),
          children: [
            const TextSpan(
                text: 'I build Flutter apps for Android, iOS and the web — '),
            TextSpan(
              text: 'seven of them are live',
              style: Txt.display(size, italic: true, color: Palette.signal),
            ),
            const TextSpan(text: ' in the stores today.'),
          ],
        ),
      );

      final ctas = Wrap(
        spacing: 26,
        runSpacing: 16,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          InkButton('See the work', onTap: onSeeWork),
          HoverLink('Download CV', cvUrl, style: Txt.body(size: 14.5)),
        ],
      );

      final text = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Reveal(child: kicker),
          SizedBox(height: compact ? 22 : 30),
          Reveal(delay: 90, child: headline),
          const SizedBox(height: 28),
          Reveal(
            delay: 200,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Text(introBody,
                  style: Txt.body(size: 17, color: Palette.inkSoft)),
            ),
          ),
          const SizedBox(height: 34),
          Reveal(delay: 300, child: ctas),
        ],
      );

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (split)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: text),
                SizedBox(width: constraints.maxWidth >= 860 ? 52 : 36),
                SizedBox(
                  width: constraints.maxWidth >= 860 ? 250 : 210,
                  child: const Padding(
                    padding: EdgeInsets.only(top: 34),
                    child: Portrait(),
                  ),
                ),
              ],
            )
          else ...[
            // Narrow: the figure sits above the statement, left-aligned like
            // an inset photo in a column of text.
            const Align(
              alignment: Alignment.centerLeft,
              child: SizedBox(width: 196, child: Portrait()),
            ),
            const SizedBox(height: 28),
            text,
          ],
          SizedBox(height: compact ? 56 : 76),
          const Reveal(delay: 420, child: _Facts()),
        ],
      );
    });
  }
}

class _Facts extends StatelessWidget {
  const _Facts();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final perRow = constraints.maxWidth >= 640 ? 4 : 2;
      final cell = (constraints.maxWidth / perRow).floorToDouble();
      return Wrap(
        runSpacing: 28,
        children: [
          for (final (value, label) in facts)
            SizedBox(width: cell, child: _Fact(value: value, label: label)),
        ],
      );
    });
  }
}

class _Fact extends StatefulWidget {
  const _Fact({required this.value, required this.label});

  final String value;
  final String label;

  @override
  State<_Fact> createState() => _FactState();
}

class _FactState extends State<_Fact> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: Padding(
        padding: const EdgeInsets.only(right: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TickRule(tick: _hover ? 64 : 18),
            const SizedBox(height: 14),
            Text(widget.value, style: Txt.display(46)),
            const SizedBox(height: 6),
            Text(widget.label.toUpperCase(), style: Txt.mono()),
          ],
        ),
      ),
    );
  }
}
