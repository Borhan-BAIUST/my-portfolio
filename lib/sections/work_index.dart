import 'package:flutter/material.dart';

import '../data.dart';
import '../theme.dart';
import '../widgets/common.dart';

/// The work, laid out as a ruled index. Each row opens in place.
class WorkIndex extends StatelessWidget {
  const WorkIndex({super.key});

  @override
  Widget build(BuildContext context) {
    final compact = isCompact(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHead(
          no: '01',
          title: 'Index of work',
          note: '${projects.length} projects — select a row',
        ),
        if (!compact) const _HeaderRow(),
        for (final p in projects) ProjectRow(project: p, compact: compact),
      ],
    );
  }
}

class _HeaderRow extends StatelessWidget {
  const _HeaderRow();

  @override
  Widget build(BuildContext context) {
    final s = Txt.mono(size: 10.5);
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Palette.ink)),
      ),
      child: Row(
        children: [
          SizedBox(width: 52, child: Text('NO.', style: s)),
          Expanded(flex: 5, child: Text('PROJECT', style: s)),
          Expanded(flex: 3, child: Text('DOMAIN', style: s)),
          Expanded(flex: 4, child: Text('STACK', style: s)),
          SizedBox(width: 110, child: Text('STATUS', style: s)),
          const SizedBox(width: 30),
        ],
      ),
    );
  }
}

class ProjectRow extends StatefulWidget {
  const ProjectRow({super.key, required this.project, required this.compact});

  final Project project;
  final bool compact;

  @override
  State<ProjectRow> createState() => _ProjectRowState();
}

class _ProjectRowState extends State<ProjectRow> {
  bool _open = false;
  bool _hover = false;

  static const _d = Duration(milliseconds: 260);

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    final lit = _hover || _open;

    final toggle = AnimatedContainer(
      duration: _d,
      width: 28,
      height: 28,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: _open ? Palette.ink : Palette.paperClear,
        border: Border.all(color: lit ? Palette.ink : Palette.rule),
      ),
      child: AnimatedRotation(
        turns: _open ? 0.125 : 0,
        duration: _d,
        curve: Curves.easeOutCubic,
        child: Text('+',
            style: Txt.body(
                size: 17, color: _open ? Palette.onForest : Palette.ink)),
      ),
    );

    final number = AnimatedDefaultTextStyle(
      duration: _d,
      style: Txt.mono(color: lit ? Palette.signalInk : Palette.muted),
      child: Text(p.no),
    );

    final name = AnimatedPadding(
      duration: _d,
      curve: Curves.easeOutCubic,
      padding: EdgeInsets.only(left: lit ? 8 : 0),
      child: Text(p.name, style: Txt.display(widget.compact ? 22 : 25)),
    );

    final head = widget.compact
        ? Row(
            children: [
              SizedBox(width: 38, child: number),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    name,
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        StatusTag(p.status),
                        const SizedBox(width: 10),
                        Flexible(
                          child: Text('· ${p.domain.toUpperCase()}',
                              overflow: TextOverflow.ellipsis,
                              style: Txt.mono()),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              toggle,
            ],
          )
        : Row(
            children: [
              SizedBox(width: 52, child: number),
              Expanded(flex: 5, child: name),
              Expanded(
                flex: 3,
                child: Text(p.domain,
                    style: Txt.body(size: 14, color: Palette.muted)),
              ),
              Expanded(
                flex: 4,
                child: Text(p.stack.take(3).join(' · '),
                    style: Txt.mono(size: 11)),
              ),
              SizedBox(width: 110, child: StatusTag(p.status)),
              toggle,
            ],
          );

    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Palette.rule)),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MouseRegion(
                cursor: SystemMouseCursors.click,
                onEnter: (_) => setState(() => _hover = true),
                onExit: (_) => setState(() => _hover = false),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => setState(() => _open = !_open),
                  child: AnimatedContainer(
                    duration: _d,
                    color: lit ? Palette.paperDeep : Palette.paperClear,
                    padding: EdgeInsets.symmetric(
                        vertical: widget.compact ? 18 : 22, horizontal: 14),
                    child: head,
                  ),
                ),
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 320),
                curve: Curves.easeOutCubic,
                alignment: Alignment.topCenter,
                child: _open
                    ? Container(
                        width: double.infinity,
                        color: Palette.paperDeep,
                        child: _Details(project: p, compact: widget.compact),
                      )
                    : const SizedBox(width: double.infinity),
              ),
            ],
          ),
          // Persimmon edge marks the open (or hovered) row.
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: AnimatedContainer(
              duration: _d,
              width: _open ? 3 : (_hover ? 2 : 0),
              color: Palette.signal,
            ),
          ),
        ],
      ),
    );
  }
}

class _Details extends StatelessWidget {
  const _Details({required this.project, required this.compact});

  final Project project;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final p = project;

    final main = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(p.summary, style: Txt.display(compact ? 19 : 21)),
        const SizedBox(height: 22),
        Text('WHAT I BUILT', style: Txt.mono()),
        const SizedBox(height: 12),
        for (final b in p.built) Bullet(b),
      ],
    );

    final side = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (p.metric != null) ...[
          const TickRule(tick: 18),
          const SizedBox(height: 10),
          Text('IN NUMBERS', style: Txt.mono()),
          const SizedBox(height: 6),
          Text(p.metric!, style: Txt.display(22, italic: true)),
          const SizedBox(height: 24),
        ],
        Text('STACK', style: Txt.mono()),
        const SizedBox(height: 10),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [for (final s in p.stack) StackTag(s)],
        ),
        if (p.links.isNotEmpty) ...[
          const SizedBox(height: 24),
          Text('LINKS', style: Txt.mono()),
          const SizedBox(height: 10),
          Wrap(
            spacing: 18,
            runSpacing: 12,
            children: [
              for (final l in p.links)
                HoverLink(l.label, l.url, style: Txt.body(size: 14)),
            ],
          ),
        ],
      ],
    );

    return Padding(
      padding: EdgeInsets.fromLTRB(compact ? 52 : 66, 4, 18, 34),
      child: compact
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [main, const SizedBox(height: 22), side],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 6, child: main),
                const SizedBox(width: 48),
                Expanded(flex: 4, child: side),
              ],
            ),
    );
  }
}
