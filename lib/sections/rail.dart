import 'package:flutter/material.dart';

import '../data.dart';
import '../theme.dart';
import '../widgets/common.dart';

/// Fixed forest column on wide screens: identity, section index, status, links.
class Rail extends StatelessWidget {
  const Rail({super.key, required this.active, required this.onNavigate});

  final int active;
  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Palette.forest,
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: IntrinsicHeight(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(36, 48, 30, 34),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _Monogram(),
                    const SizedBox(height: 28),
                    Text.rich(
                      TextSpan(
                        style: Txt.display(34, color: Palette.onForest),
                        children: [
                          const TextSpan(text: 'Md Borhan\n'),
                          TextSpan(
                            text: 'Uddin',
                            style: Txt.display(34,
                                color: Palette.onForest, italic: true),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text('FLUTTER DEVELOPER',
                        style: Txt.mono(color: Palette.brass)),
                    Text('ANDROID · iOS · WEB',
                        style: Txt.mono(color: Palette.onForestMuted)),
                    const SizedBox(height: 44),
                    Container(height: 1, color: Palette.forestRule),
                    const SizedBox(height: 18),
                    Text('CONTENTS',
                        style: Txt.mono(color: Palette.onForestMuted)),
                    const SizedBox(height: 10),
                    for (var i = 0; i < navItems.length; i++)
                      _NavItem(
                        no: '0${i + 1}',
                        label: navItems[i],
                        active: i == active,
                        onTap: () => onNavigate(i),
                      ),
                    const Spacer(),
                    const SizedBox(height: 40),
                    const Availability(onDark: true),
                    const SizedBox(height: 12),
                    const LocalClock(color: Palette.onForestMuted),
                    const SizedBox(height: 22),
                    Container(height: 1, color: Palette.forestRule),
                    const SizedBox(height: 18),
                    const ContactLinks(onDark: true),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Initials set in a square, the one ornament on the page.
class _Monogram extends StatelessWidget {
  const _Monogram();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(border: Border.all(color: Palette.brass)),
      child: Text('bu',
          style: Txt.display(22, color: Palette.brass, italic: true)),
    );
  }
}

class _NavItem extends StatefulWidget {
  const _NavItem({
    required this.no,
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String no;
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final lit = widget.active || _hover;
    const d = Duration(milliseconds: 240);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              SizedBox(
                width: 34,
                child: AnimatedDefaultTextStyle(
                  duration: d,
                  style: Txt.mono(
                      color: widget.active
                          ? Palette.signal
                          : Palette.onForestMuted),
                  child: Text(widget.no),
                ),
              ),
              AnimatedContainer(
                duration: d,
                curve: Curves.easeOutCubic,
                width: widget.active ? 22 : (_hover ? 10 : 0),
                height: 1,
                margin: EdgeInsets.only(right: lit ? 12 : 0),
                color: widget.active ? Palette.signal : Palette.onForest,
              ),
              AnimatedDefaultTextStyle(
                duration: d,
                style: Txt.body(
                  size: 15.5,
                  color: lit ? Palette.onForest : Palette.onForestMuted,
                  weight: widget.active ? FontWeight.w500 : FontWeight.w400,
                ),
                child: Text(widget.label),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Availability extends StatelessWidget {
  const Availability({super.key, this.onDark = false});

  final bool onDark;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 7),
          child: PulseDot(color: Palette.live),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text('Open to Flutter roles — remote or on-site',
              style: Txt.body(
                  size: 13.5, color: onDark ? Palette.onForest : Palette.ink)),
        ),
      ],
    );
  }
}

class ContactLinks extends StatelessWidget {
  const ContactLinks({super.key, this.onDark = false});

  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final style = Txt.body(size: 13.5);
    return Wrap(
      spacing: 16,
      runSpacing: 10,
      children: [
        HoverLink('Email', 'mailto:$email',
            style: style, arrow: false, onDark: onDark),
        HoverLink('GitHub', githubUrl, style: style, onDark: onDark),
        HoverLink('LinkedIn', linkedinUrl, style: style, onDark: onDark),
        HoverLink('CV (PDF)', cvUrl, style: style, onDark: onDark),
      ],
    );
  }
}

/// Full-bleed forest band used instead of the rail below 1000px.
class CompactHeader extends StatelessWidget {
  const CompactHeader({super.key, required this.pad});

  final double pad;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Palette.forest,
      padding: EdgeInsets.fromLTRB(pad, 26, pad, 26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text.rich(
                      TextSpan(
                        style: Txt.display(28, color: Palette.onForest),
                        children: [
                          const TextSpan(text: 'Md Borhan '),
                          TextSpan(
                            text: 'Uddin',
                            style: Txt.display(28,
                                color: Palette.onForest, italic: true),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text('FLUTTER DEVELOPER — ANDROID · iOS · WEB',
                        style: Txt.mono(color: Palette.brass)),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              const _Monogram(),
            ],
          ),
          const SizedBox(height: 18),
          Container(height: 1, color: Palette.forestRule),
          const SizedBox(height: 16),
          const Availability(onDark: true),
          const SizedBox(height: 6),
          const LocalClock(color: Palette.onForestMuted),
          const SizedBox(height: 16),
          const ContactLinks(onDark: true),
        ],
      ),
    );
  }
}
