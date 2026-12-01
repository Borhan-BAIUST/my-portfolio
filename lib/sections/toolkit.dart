import 'package:flutter/material.dart';

import '../data.dart';
import '../theme.dart';
import '../widgets/common.dart';

/// Skill groups in a true hairline grid.
class ToolkitSection extends StatelessWidget {
  const ToolkitSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHead(
            no: '04', title: 'Toolkit', note: 'Six areas I work in'),
        LayoutBuilder(builder: (context, constraints) {
          final cols = constraints.maxWidth >= 820
              ? 3
              : constraints.maxWidth >= 520
                  ? 2
                  : 1;
          final cell = (constraints.maxWidth / cols).floorToDouble();
          return Container(
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: Palette.rule),
                left: BorderSide(color: Palette.rule),
              ),
            ),
            child: Wrap(
              children: [
                for (var i = 0; i < toolkit.length; i++)
                  SizedBox(
                    width: cell,
                    child: _Cell(group: toolkit[i], index: i + 1),
                  ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

class _Cell extends StatefulWidget {
  const _Cell({required this.group, required this.index});

  final SkillGroup group;
  final int index;

  @override
  State<_Cell> createState() => _CellState();
}

class _CellState extends State<_Cell> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final g = widget.group;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        decoration: BoxDecoration(
          color: _hover ? Palette.paperDeep : Palette.paperClear,
          border: const Border(
            right: BorderSide(color: Palette.rule),
            bottom: BorderSide(color: Palette.rule),
          ),
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 26),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 240),
                          style: Txt.mono(
                              color: _hover ? Palette.signalInk : Palette.ink),
                          child: Text(g.label.toUpperCase()),
                        ),
                      ),
                      Text(widget.index.toString().padLeft(2, '0'),
                          style: Txt.mono()),
                    ],
                  ),
                  const SizedBox(height: 14),
                  for (final item in g.items)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 3),
                      child: Text(item,
                          style: Txt.body(size: 14.5, color: Palette.inkSoft)),
                    ),
                ],
              ),
            ),
            Positioned(
              left: 0,
              top: 0,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 320),
                curve: Curves.easeOutCubic,
                height: 3,
                width: _hover ? 64 : 0,
                color: Palette.signal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
