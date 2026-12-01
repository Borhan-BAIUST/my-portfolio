import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data.dart';
import '../theme.dart';
import '../widgets/common.dart';

class OpenSourceSection extends StatelessWidget {
  const OpenSourceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final compact = isCompact(context);

    final info = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('flutter_zoom_image',
            style: Txt.display(compact ? 28 : 32, italic: true)),
        const SizedBox(height: 12),
        Text(
          'A published Flutter package with two zoom widgets: ZoomImage for '
          'pinch, pan and scroll with a programmatic controller, and TileZoom, '
          'a draggable in-place magnifier.',
          style: Txt.body(size: 16, color: Palette.inkSoft),
        ),
        const SizedBox(height: 24),
        for (final (k, v) in packageFacts)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 9),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: Palette.rule)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 124,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 3),
                    child: Text(k.toUpperCase(), style: Txt.mono()),
                  ),
                ),
                Expanded(child: Text(v, style: Txt.body(size: 14.5))),
              ],
            ),
          ),
        Container(height: 1, color: Palette.rule),
        const SizedBox(height: 24),
        const HoverLink('View on pub.dev', pubDevUrl),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHead(no: '05', title: 'Open source'),
        if (compact) ...[
          info,
          const SizedBox(height: 30),
          const _CodeCard(),
        ] else
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 5, child: info),
              const SizedBox(width: 40),
              const Expanded(flex: 5, child: _CodeCard()),
            ],
          ),
      ],
    );
  }
}

/// Forest code block with light syntax colour and a copy control.
class _CodeCard extends StatefulWidget {
  const _CodeCard();

  @override
  State<_CodeCard> createState() => _CodeCardState();
}

class _CodeCardState extends State<_CodeCard> {
  bool _copied = false;
  bool _hover = false;

  Future<void> _copy() async {
    await Clipboard.setData(const ClipboardData(text: packageSnippet));
    if (!mounted) return;
    setState(() => _copied = true);
    await Future.delayed(const Duration(milliseconds: 1600));
    if (mounted) setState(() => _copied = false);
  }

  /// Colours one line: comments muted, quoted strings brass, `import` and
  /// YAML keys in the accent/ink tones.
  TextSpan _line(String line) {
    final base = Txt.mono(size: 12.5, color: Palette.onForest);
    final t = line.trimLeft();
    if (t.startsWith('#') || t.startsWith('//')) {
      return TextSpan(
          text: line, style: base.copyWith(color: Palette.onForestMuted));
    }
    final q = line.indexOf("'");
    if (q >= 0) {
      final before = line.substring(0, q);
      return TextSpan(children: [
        TextSpan(
            text: before,
            style: base.copyWith(
                color: before.trim() == 'import'
                    ? Palette.signal
                    : Palette.onForest)),
        TextSpan(
            text: line.substring(q),
            style: base.copyWith(color: Palette.brass)),
      ]);
    }
    final c = line.indexOf(':');
    if (c >= 0) {
      return TextSpan(children: [
        TextSpan(text: line.substring(0, c + 1), style: base),
        TextSpan(
            text: line.substring(c + 1),
            style: base.copyWith(color: Palette.brass)),
      ]);
    }
    return TextSpan(text: line, style: base);
  }

  @override
  Widget build(BuildContext context) {
    final lines = packageSnippet.split('\n');
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Palette.forest,
        border: Border(top: BorderSide(color: Palette.signal, width: 3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(22, 14, 14, 14),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: Palette.forestRule)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text('GETTING STARTED',
                      style: Txt.mono(color: Palette.onForestMuted)),
                ),
                MouseRegion(
                  cursor: SystemMouseCursors.click,
                  onEnter: (_) => setState(() => _hover = true),
                  onExit: (_) => setState(() => _hover = false),
                  child: GestureDetector(
                    onTap: _copy,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: _copied
                            ? Palette.live
                            : (_hover ? Palette.forestRaised : Palette.forest),
                        border: Border.all(
                            color: _copied ? Palette.live : Palette.forestRule),
                      ),
                      child: Text(_copied ? 'COPIED ✓' : 'COPY',
                          style: Txt.mono(size: 11, color: Palette.onForest)),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 18, 22, 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < lines.length; i++)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 44,
                        child: Text('${i + 1}'.padLeft(2),
                            textAlign: TextAlign.right,
                            style: Txt.mono(
                                size: 12.5, color: Palette.forestRule)),
                      ),
                      const SizedBox(width: 18),
                      Expanded(child: Text.rich(_line(lines[i]))),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
